#!/usr/bin/env bash
# Called by the CI workflow after checkout. No writes except workflow outputs;
# verification is never publication.
set -euo pipefail

version=$(node -p "require('./package.json').version")
pending=true
if git rev-parse -q --verify "refs/tags/v${version}" >/dev/null; then
  pending=false
fi

dry=false
docker=false
case "${GITHUB_EVENT_NAME:?}" in
  pull_request)
    # Select the union of current labels; dependency-check is the explicit
    # default for CVE + peers and never disables other selections.
    selection=$(jq -r '
      .pull_request.labels
      | if type != "array" then error("Missing PR labels")
        elif any(type != "object" or (.name | type != "string")) then error("Invalid PR label")
        else [
          any(.name == "release-check" or .name == "publish-dry-run"),
          any(.name == "release-check" or .name == "docker-smoke")
        ] | @tsv end
      ' "${GITHUB_EVENT_PATH:?}")
    IFS=$'\t' read -r dry docker <<< "$selection"
    ;;
  push)
    if [[ "${GITHUB_REF:?}" == refs/heads/main && "$pending" == true ]]; then
      dry=true
      docker=true
    fi
    ;;
  workflow_dispatch)
    dry=true
    docker=true
    ;;
  schedule)
    ;;
  *)
    echo "Unsupported CI event: $GITHUB_EVENT_NAME" >&2
    exit 1
    ;;
esac

printf 'pending=%s\ndry_requested=%s\ndocker_requested=%s\n' "$pending" "$dry" "$docker"
