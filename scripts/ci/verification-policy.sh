#!/usr/bin/env bash
# Called by the CI workflow after checkout. No writes except workflow outputs;
# a full check is verification only, never publication.
set -euo pipefail

version=$(node -p "require('./package.json').version")
pending=true
if git rev-parse -q --verify "refs/tags/v${version}" >/dev/null; then
  pending=false
fi

full=false
case "${GITHUB_EVENT_NAME:?}" in
  pull_request)
    # The event payload, not the PR base branch or draft state, is authoritative.
    # Legacy labels are deliberately not selectors in this version.
    full=$(jq -r '.pull_request.labels | if type == "array" then any(.name == "release-check") else error("Missing PR labels") end' "${GITHUB_EVENT_PATH:?}")
    ;;
  push)
    if [[ "${GITHUB_REF:?}" == refs/heads/main && "$pending" == true ]]; then
      full=true
    fi
    ;;
  workflow_dispatch)
    full=true
    ;;
  schedule)
    ;;
  *)
    echo "Unsupported CI event: $GITHUB_EVENT_NAME" >&2
    exit 1
    ;;
esac

printf 'pending=%s\nfull=%s\n' "$pending" "$full"
