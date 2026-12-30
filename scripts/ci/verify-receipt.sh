#!/usr/bin/env bash
# Final verification receipt: a skipped requested job is never a green gate.
set -euo pipefail

fail() { printf 'Verification incomplete: %s\n' "$*" >&2; exit 1; }
for flag in "${PENDING:-}" "${DRY_REQUESTED:-}" "${DOCKER_REQUESTED:-}"; do
  [[ "$flag" == true || "$flag" == false ]] || fail "missing/invalid policy output"
done
for result in "${ROUTING_RESULT:-}" "${CVE_RESULT:-}" "${PEERS_RESULT:-}"; do
  [[ "$result" == success ]] || fail "fast gate did not succeed"
done

case "${GITHUB_EVENT_NAME:?}" in
  push)
    [[ "${GITHUB_REF:?}" == refs/heads/main ]] || fail "unexpected push ref"
    [[ "$DRY_REQUESTED" == "$PENDING" && "$DOCKER_REQUESTED" == "$PENDING" ]] || fail "main push selection disagrees with pending version"
    ;;
  workflow_dispatch)
    [[ "$DRY_REQUESTED" == true && "$DOCKER_REQUESTED" == true ]] || fail "manual verification requires both full gates"
    ;;
  schedule)
    [[ "$DRY_REQUESTED" == false && "$DOCKER_REQUESTED" == false ]] || fail "schedule must select fast gates only"
    ;;
  pull_request) ;;
  *) fail "unknown event" ;;
esac

check_requested() {
  local name=$1 requested=$2 result=$3
  if [[ "$requested" == true ]]; then
    [[ "$result" == success ]] || fail "$name requested but result was ${result:-missing}"
  else
    [[ "$result" == skipped ]] || fail "$name unrequested but result was ${result:-missing}"
  fi
}
check_requested "publish dry-run" "$DRY_REQUESTED" "${DRY_RESULT:-}"
check_requested "Docker smoke matrix" "$DOCKER_REQUESTED" "${DOCKER_RESULT:-}"
printf 'Verified fast gates, dry=%s, docker=%s\n' "$DRY_REQUESTED" "$DOCKER_REQUESTED"
