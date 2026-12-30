#!/usr/bin/env bash
# Exercise actual routing and actual workflow gate expressions against fixtures.
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
policy="$root/scripts/ci/verification-policy.sh"
fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
cd "$fixture"
git init -q
printf '{"version":"0.0.78"}\n' > package.json
git -c user.name=CI-fixture -c user.email=fixture@example.invalid commit --allow-empty -qm fixture
tests=0
expect() {
  local event=$1 ref=$2 payload=$3 pending=$4 dry=$5 docker=$6 actual
  printf '%s\n' "$payload" > event.json
  actual=$(GITHUB_EVENT_NAME="$event" GITHUB_REF="$ref" GITHUB_EVENT_PATH="$fixture/event.json" bash "$policy")
  if [[ "$actual" != "$(printf 'pending=%s\ndry_requested=%s\ndocker_requested=%s' "$pending" "$dry" "$docker")" ]]; then
    printf 'FAIL: %s %s %s\n%s\n' "$event" "$ref" "$payload" "$actual" >&2
    exit 1
  fi
  tests=$((tests + 1))
}
# Exhaustive 2^4 combinations for all meaningful PR events. Use a stacked
# base and draft so neither base filtering nor draft gating can regress.
for action in opened synchronize reopened labeled unlabeled; do
  for ((mask=0; mask<16; mask++)); do
    labels='[]'
    for ((bit=0; bit<4; bit++)); do
      names=(dependency-check publish-dry-run docker-smoke release-check)
      if (( (mask & (1 << bit)) != 0 )); then
        labels=$(jq -c --arg n "${names[$bit]}" '. + [{name:$n}]' <<< "$labels")
      fi
    done
    dry=false; docker=false
    if (( mask & (2|8) )); then dry=true; fi
    if (( mask & (4|8) )); then docker=true; fi
    payload=$(jq -cn --arg action "$action" --argjson labels "$labels" '{action:$action,pull_request:{base:{ref:"docs/predecessor"},draft:true,labels:$labels}}')
    expect pull_request refs/pull/1/merge "$payload" true "$dry" "$docker"
  done
done
expect pull_request refs/pull/1/merge '{"pull_request":{"base":{"ref":"main"},"draft":false,"labels":[{"name":"documentation"}]}}' true false false
expect pull_request refs/pull/1/merge '{"pull_request":{"base":{"ref":"dev"},"labels":[{"name":"documentation"},{"name":"docker-smoke"}]}}' true false true
expect push refs/heads/main '{}' true true true
expect push refs/heads/dev '{}' true false false
expect schedule refs/heads/main '{}' true false false
expect workflow_dispatch refs/heads/chore/fixture '{}' true true true
git tag v0.0.78
expect push refs/heads/main '{}' false false false
expect schedule refs/heads/main '{}' false false false
expect workflow_dispatch refs/heads/main '{}' false true true
for payload in '{}' '{"pull_request":{"labels":[null]}}' '{"pull_request":{"labels":[{"name":123}]}}'; do
  printf '%s\n' "$payload" > event.json
  if GITHUB_EVENT_NAME=pull_request GITHUB_REF=refs/pull/1/merge GITHUB_EVENT_PATH="$fixture/event.json" bash "$policy" >/dev/null 2>&1; then
    echo 'FAIL: missing or malformed PR payload accepted' >&2
    exit 1
  fi
  tests=$((tests + 1))
done
printf '%s routing policy cases passed\n' "$tests"

# Read the actual GitHub conditions (a JS-compatible subset) rather than a
# duplicate gate implementation. Explicitly model the default success()
# applied to dry, and exhaustively evaluate Docker's explicit status guard.
node --input-type=commonjs - "$root/.github/workflows/ci.yml" <<'JS'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const workflow = fs.readFileSync(process.argv[2], 'utf8');
const expression = (job) => {
  const section = workflow.split(`  ${job}:\n`)[1];
  assert(section, `missing job ${job}`);
  const expr = section.match(/^    if: \$\{\{ (.+) \}\}$/m);
  assert(expr, `missing ${job} condition`);
  // GitHub permits hyphenated identifiers; JavaScript uses bracket access.
  return new vm.Script(expr[1].replaceAll('needs.should-release', "needs['should-release']"));
};
const dryCondition = expression('dry');
const dockerCondition = expression('docker');
const states = ['success', 'failure', 'cancelled', 'skipped'];
let cases = 0;
for (const routing of states) for (const cve of states) for (const peers of states) {
  for (const dry of states) for (const dryRequested of ['true', 'false']) {
    for (const dockerRequested of ['true', 'false']) for (const wasCancelled of [true, false]) {
      const needs = {
        'should-release': {result: routing, outputs: {dry_requested: dryRequested, docker_requested: dockerRequested}},
        cve: {result: cve}, peers: {result: peers}, dry: {result: dry},
      };
      const fastGreen = [routing, cve, peers].every((state) => state === 'success');
      const context = {needs, cancelled: () => wasCancelled};
      assert.equal(fastGreen && !wasCancelled && dryCondition.runInNewContext(context), fastGreen && !wasCancelled && dryRequested === 'true');
      const expected = !wasCancelled && fastGreen && dockerRequested === 'true' &&
        (dryRequested === 'true' ? dry === 'success' : dry === 'skipped');
      assert.equal(dockerCondition.runInNewContext(context), expected, JSON.stringify({needs, wasCancelled}));
      cases++;
    }
  }
}
const group = workflow.match(/^  group: (.+)$/m)[1];
const key = (event, pr, ref, action) => group.replace(/\$\{\{ (.+?) \}\}/g, (_, expr) =>
  new vm.Script(expr).runInNewContext({github: {event_name: event, event: {action, pull_request: {number: pr}}, ref}}));
assert.equal(key('pull_request', 11, 'refs/pull/11/merge', 'labeled'), key('pull_request', 11, 'refs/pull/11/merge', 'synchronize'));
assert.notEqual(key('pull_request', 11, 'refs/pull/11/merge'), key('pull_request', 12, 'refs/pull/12/merge'));
assert.equal(new Set(['push', 'schedule', 'workflow_dispatch'].map(e => key(e, undefined, 'refs/heads/main'))).size, 3);
assert.match(workflow.split('  receipt:\n')[1], /^    name: Quality$/m);
const receiptCondition = expression('receipt');
assert.equal(receiptCondition.runInNewContext({cancelled: () => false}), true);
assert.equal(receiptCondition.runInNewContext({cancelled: () => true}), false);
console.log(`${cases} workflow gate combinations, 3 concurrency assertions and 2 receipt status assertions passed`);
JS

receipt="$root/scripts/ci/verify-receipt.sh"
receipts=0
receipt_expect() {
  local expected=$1 event=$2 pending=$3 dry=$4 docker=$5 route=$6 cve=$7 peers=$8 dry_result=$9 docker_result=${10}
  local actual=fail
  if GITHUB_EVENT_NAME="$event" GITHUB_REF=refs/heads/main PENDING="$pending" DRY_REQUESTED="$dry" DOCKER_REQUESTED="$docker" ROUTING_RESULT="$route" CVE_RESULT="$cve" PEERS_RESULT="$peers" DRY_RESULT="$dry_result" DOCKER_RESULT="$docker_result" bash "$receipt" >/dev/null 2>&1; then actual=pass; fi
  [[ "$expected" == "$actual" ]] || { echo "FAIL receipt $*" >&2; exit 1; }
  receipts=$((receipts + 1))
}
for dry in true false; do
  for docker in true false; do
    for dry_result in success skipped failure cancelled missing; do
      for docker_result in success skipped failure cancelled missing; do
        expected=fail
        if { [[ "$dry" == true && "$dry_result" == success ]] || [[ "$dry" == false && "$dry_result" == skipped ]]; } &&
           { [[ "$docker" == true && "$docker_result" == success ]] || [[ "$docker" == false && "$docker_result" == skipped ]]; }; then expected=pass; fi
        receipt_expect "$expected" pull_request true "$dry" "$docker" success success success "$dry_result" "$docker_result"
      done
    done
  done
done
receipt_expect pass push true true true success success success success success
receipt_expect pass push false false false success success success skipped skipped
receipt_expect fail push true false false success success success skipped skipped
receipt_expect fail push true true false success success success success skipped
receipt_expect fail workflow_dispatch true false false success success success skipped skipped
receipt_expect pass workflow_dispatch true true true success success success success success
receipt_expect pass schedule true false false success success success skipped skipped
receipt_expect fail schedule true true true success success success success success
receipt_expect fail pull_request true true true skipped success success success success
receipt_expect fail pull_request true true true success failure success success success
receipt_expect fail pull_request true true true success success cancelled success success
receipt_expect fail pull_request '' true true success success success success success
receipt_expect fail pull_request true '' true success success success skipped success
receipt_expect fail pull_request true true '' success success success success skipped
printf '%s final receipt cases passed\n' "$receipts"
