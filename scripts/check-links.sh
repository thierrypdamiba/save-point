#!/bin/sh
# Fails when a relative link in a tracked Markdown file points at a path that does not exist.
# Usage: sh scripts/check-links.sh [repo-root]   (default: the repository this script is in)
# Checks inline links like [text](path), [text](path#anchor) and [text](#anchor). Skips http, https
# and mailto. An anchor must match a heading in the target Markdown file, using GitHub's rule:
# lower case, punctuation dropped, spaces to hyphens, a repeated heading gets -1, -2. Anchors in
# non-Markdown targets and headings with non-ASCII letters are not checked. Links inside fenced
# code blocks are skipped.
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
cd "$root"
bad=0; n=0
# slugs <file>: one GitHub heading anchor per line.
slugs() {
  awk '/^```/ { fence = !fence; next } !fence && /^#+[ \t]/' "$1" | sed 's/^#*[ \t]*//; s/[ \t]*#*[ \t]*$//; s/`//g' |
    tr 'A-Z' 'a-z' | sed 's/[^a-z0-9 _-]//g; s/ /-/g' |
    awk '{ k = $0; if (k in seen) { print k "-" seen[k]; seen[k]++ } else { print k; seen[k] = 1 } }'
}
if git rev-parse --git-dir >/dev/null 2>&1; then files=$(git ls-files '*.md'); else files=$(find . -name '*.md' | sed 's|^\./||'); fi
for f in $files; do
  [ -f "$f" ] || continue
  d=$(dirname "$f"); n=$((n + 1))
  links=$(awk '/^```/ { fence = !fence; next } !fence' "$f" | grep -o '\]([^)]*)' | sed 's/^](//; s/)$//' || true)
  [ -n "$links" ] || continue
  printf '%s\n' "$links" | while IFS= read -r l; do
    l=${l%% *}; a=''
    case "$l" in *'#'*) a=${l#*#}; l=${l%%#*} ;; esac
    case "$l" in http://*|https://*|mailto:*) continue ;; esac
    if [ -z "$l" ]; then t=$f; else t=$d/$l; [ -e "$t" ] || { echo "BROKEN $f -> $l"; continue; }; fi
    [ -n "$a" ] && [ -f "$t" ] || continue
    case "$t" in *.md) ;; *) continue ;; esac
    slugs "$t" | grep -qxF -- "$a" || echo "BROKEN ANCHOR $f -> ${l:-(this file)}#$a"
  done > "${TMPDIR:-/tmp}/check-links.$$" || true
  if [ -s "${TMPDIR:-/tmp}/check-links.$$" ]; then cat "${TMPDIR:-/tmp}/check-links.$$"; bad=1; fi
done
rm -f "${TMPDIR:-/tmp}/check-links.$$"
[ "$bad" = 0 ] || exit 1
echo "links ok in $n Markdown files"
