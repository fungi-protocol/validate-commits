#!/usr/bin/env bash
# shellcheck disable=SC2154 # action.yml sets REVISIONS and BASE_SHA.
set -euo pipefail

if [[ -z $REVISIONS ]]; then
  if [[ $GITHUB_EVENT_NAME != pull_request && $GITHUB_EVENT_NAME != merge_group ]]; then
    echo "Set the revisions input on events other than pull_request and merge_group." >&2
    exit 1
  fi
  if [[ -z $BASE_SHA ]]; then
    echo "This event has no base SHA; set the revisions input." >&2
    exit 1
  fi
  REVISIONS="$BASE_SHA..HEAD"
fi
nix run "path:$GITHUB_ACTION_PATH#validate-commits" -- "$REVISIONS"
