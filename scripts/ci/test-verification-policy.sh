#!/usr/bin/env bash
# Exercise the real routing script against disposable version/tag/event fixtures.
set -euo pipefail
policy="$(cd "$(dirname "$0")" && pwd)/verification-policy.sh"
fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
cd "$fixture"
git init -q
printf '{"version":"0.0.75"}\n' > package.json
git -c user.name=CI-fixture -c user.email=fixture@example.invalid commit --allow-empty -qm fixture
tests=0
expect() {
  local event=$1 ref=$2 payload=$3 pending=$4 full=$5 actual
  printf '%s\n' "$payload" > event.json
  actual=$(GITHUB_EVENT_NAME="$event" GITHUB_REF="$ref" GITHUB_EVENT_PATH="$fixture/event.json" bash "$policy")
  if [[ "$actual" != "$(printf 'pending=%s\nfull=%s' "$pending" "$full")" ]]; then
    printf 'FAIL: %s %s %s\n%s\n' "$event" "$ref" "$payload" "$actual" >&2
    exit 1
  fi
  tests=$((tests + 1))
}
for base in main dev fix/database-diagnostic-redaction; do
  expect pull_request refs/pull/1/merge "{\"pull_request\":{\"base\":{\"ref\":\"$base\"},\"draft\":true,\"labels\":[]}}" true false
  expect pull_request refs/pull/1/merge "{\"pull_request\":{\"base\":{\"ref\":\"$base\"},\"draft\":true,\"labels\":[{\"name\":\"release-check\"}]}}" true true
done
expect pull_request refs/pull/1/merge '{"pull_request":{"labels":[{"name":"publish-dry-run"},{"name":"docker-smoke"}]}}' true false
expect pull_request refs/pull/1/merge '{"pull_request":{"labels":[{"name":"docker-smoke"},{"name":"release-check"}]}}' true true
expect pull_request refs/pull/1/merge '{"action":"labeled","label":{"name":"documentation"},"pull_request":{"labels":[{"name":"release-check"},{"name":"documentation"}]}}' true true
expect pull_request refs/pull/1/merge '{"action":"unlabeled","label":{"name":"release-check"},"pull_request":{"labels":[{"name":"documentation"}]}}' true false
expect pull_request refs/pull/1/merge '{"action":"labeled","label":{"name":"documentation"},"pull_request":{"labels":[{"name":"documentation"}]}}' true false
expect push refs/heads/main '{}' true true
expect push refs/heads/dev '{}' true false
expect schedule refs/heads/main '{}' true false
expect workflow_dispatch refs/heads/chore/fixture '{}' true true
git tag v0.0.75
expect push refs/heads/main '{}' false false
expect schedule refs/heads/main '{}' false false
expect workflow_dispatch refs/heads/main '{}' false true
printf '{}' > event.json
if GITHUB_EVENT_NAME=pull_request GITHUB_REF=refs/pull/1/merge GITHUB_EVENT_PATH="$fixture/event.json" bash "$policy" >/dev/null 2>&1; then
  echo 'FAIL: missing PR payload accepted' >&2
  exit 1
fi
tests=$((tests + 1))
printf '%s routing policy cases passed\n' "$tests"
