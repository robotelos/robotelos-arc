#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Checks that each new address in routes.tsv exists.
# github.com limits page requests from CI (HTTP 429), so files there are looked up in the GitHub API.
set -euo pipefail

check() {
  local url=$1 target=$1
  local -a auth=()
  if [[ $url =~ ^https://github\.com/([^/]+/[^/]+)/(blob|tree|commits)/([^/]+)/(.+)$ ]]; then
    target="https://api.github.com/repos/${BASH_REMATCH[1]}/contents/${BASH_REMATCH[4]}?ref=${BASH_REMATCH[3]}"
    if [[ -n ${GITHUB_TOKEN:-} ]]; then auth=(-H "Authorization: Bearer $GITHUB_TOKEN"); fi
  fi
  curl -sSfL --retry 3 -o /dev/null "${auth[@]}" "$target" || { echo "no answer: $url"; return 1; }
}
export -f check

tail -n +2 "$(dirname "$0")/routes.tsv" | cut -f2 | sort -u | xargs -P 4 -I{} bash -c 'check "$1"' _ {}
