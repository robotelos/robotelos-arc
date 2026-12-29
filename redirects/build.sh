#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Writes one redirect page for each former page of this site.
#
#   redirects/build.sh <output folder, must not exist>
#
# routes.tsv holds the former path and the new address. GitHub Pages cannot
# answer with a redirect status, so each page redirects the browser itself.
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
out=${1:?usage: redirects/build.sh <output folder>}
mkdir -- "$out"

page() { # <file> <target>
  mkdir -p -- "$(dirname -- "$1")"
  cat > "$1" <<HTML
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Moved to robotelos.dev</title>
<link rel="canonical" href="$2">
<script>location.replace("$2" + location.hash)</script>
<noscript><meta http-equiv="refresh" content="0; url=$2"></noscript>
</head>
<body><p>This page moved to <a href="$2">$2</a>.</p></body>
</html>
HTML
}

count=0
while IFS=$'\t' read -r path target; do
  [[ $path == path ]] && continue
  if [[ ! $path =~ ^([A-Za-z0-9._-]+/)*index\.html$ || $path == *..* ]]; then
    printf 'unexpected path: %s\n' "$path" >&2
    exit 1
  fi
  if [[ ! $target =~ ^https://(robotelos\.dev|github\.com/robotelos/robotelos)/[A-Za-z0-9./_-]*$ ]]; then
    printf 'unexpected target: %s\n' "$target" >&2
    exit 1
  fi
  page "$out/$path" "$target"
  count=$((count + 1))
done < "$here/routes.tsv"

page "$out/404.html" "https://robotelos.dev/architecture/"
cp -- "$here/../CNAME" "$out/CNAME"
printf '%d redirect pages\n' "$count"
