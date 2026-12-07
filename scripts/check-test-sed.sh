#!/bin/sh
# Fails when a script under scripts/ calls sed -i. BSD sed (macOS) needs a suffix argument after -i
# and GNU sed must not get a separate one, so the same line cannot run on both. Use the sedi helper (sedi <expr> <file>)
# in scripts/test-check-plugin.sh (sed to a temp file, then mv). Also fails on the GNU-only
# address form 0,/re/. Comment lines are skipped.
# Usage: sh scripts/check-test-sed.sh [repo-root]
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
cd "$root"
bad=0; n=0
for f in scripts/*.sh; do
  [ -f "$f" ] || continue
  [ "$f" = scripts/check-test-sed.sh ] && continue
  [ "$f" = scripts/test-check-test-sed.sh ] && continue
  n=$((n + 1))
  hits=$(awk '/^[[:space:]]*#/ { next } /(^|[^[:alnum:]_-])sed[[:space:]]+(-[[:alnum:]]*i|--in-place)/ || /sed[[:space:]]+[^|]*[\x27\"]0,\// { print FNR ":" $0 }' "$f")
  [ -z "$hits" ] || { printf '%s\n' "$hits" | cut -c1-120 | sed "s|^|GNU-ONLY SED $f:|"; bad=1; }
done
[ "$n" -gt 0 ] || { echo "no scripts found under $root" >&2; exit 1; }
[ "$bad" = 0 ] || exit 1
echo "no GNU-only sed in $n scripts"
