#!/bin/sh
# Fails when a shipped script gives sed an escape that only GNU sed reads: \r \t \n \s \S \w \W \+ \? \|.
# BSD sed on macOS reads \r in a pattern as the letter r and \t inside [...] as a backslash or the
# letter t. In hash-answer.sh that changes an answer digest, and in check-due.sh it cut the last
# letter t from a value. Put the byte in a variable (cr=$(printf '\r')) or use [[:space:]].
# Scans install.sh and save-point/scripts/*.sh, skipping comment lines. Only a line that holds the
# word sed is read, so a sed expression continued on a line without it is not checked.
# Usage: sh scripts/check-sed-escapes.sh [repo-root]   (default: the repository this script is in)
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
cd "$root"
bad=0; n=0
for f in install.sh save-point/scripts/*.sh; do
  [ -f "$f" ] || continue
  n=$((n + 1))
  # Look only at the text after the word sed, so printf '%s\n' earlier on the line is not flagged.
  hits=$(awk '
    /^[[:space:]]*#/ { next }
    match($0, /(^|[^[:alnum:]_-])sed[[:space:]]/) {
      rest = substr($0, RSTART + RLENGTH)
      if (rest ~ /\\[rtnsSwW+?|]/) print FNR ":" $0
    }' "$f")
  [ -z "$hits" ] || { printf '%s\n' "$hits" | sed "s|^|GNU-ONLY SED ESCAPE $f:|"; bad=1; }
done
[ "$n" -gt 0 ] || { echo "no scripts found under $root" >&2; exit 1; }
[ "$bad" = 0 ] || exit 1
echo "sed escapes ok for $n scripts"
