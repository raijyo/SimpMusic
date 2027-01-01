#!/usr/bin/env bash
# Lists what upstream SimpMusic (app and core) changed since the commit recorded in fork/UPSTREAM.md.
# Reads only: nothing is merged, and no branch is touched.
set -euo pipefail
cd "$(dirname "$0")/.."

since=$(sed -n 's/^- 確認済みの本家コミット: `\([0-9a-f]*\)`.*/\1/p' fork/UPSTREAM.md)
[ -n "$since" ] || { echo "No reviewed commit in fork/UPSTREAM.md" >&2; exit 1; }

git fetch -q --no-tags https://github.com/maxrave-dev/SimpMusic.git dev
head=$(git rev-parse FETCH_HEAD)
git merge-base --is-ancestor "$since" "$head" || { echo "$since is not in upstream dev (rewritten history?)" >&2; exit 1; }

echo "== SimpMusic $since..${head:0:10}"
git log --no-merges --date=short --format='%h %ad %s' "$since..$head"

old=$(git rev-parse "$since:core")
new=$(git rev-parse "$head:core")
echo
echo "== core ${old:0:10}..${new:0:10}"
if [ "$old" != "$new" ]; then
  # A bare scratch repository, so the core submodule does not have to be checked out.
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  git init -q --bare "$tmp"
  git -C "$tmp" fetch -q --no-tags --filter=blob:none https://github.com/maxrave-dev/core.git "$new" "$old"
  git -C "$tmp" log --no-merges --date=short --format='%h %ad %s' "$old..$new"
fi
