#!/bin/sh
# Fails when the docs and the eval harness disagree about how many scenarios exist.
# Checks: README says "It has N scenarios", eval/README.md lists N rows, and
# eval/scenarios holds N files. Also fails if README says no results are published
# while eval/RESULTS.md has a recorded run, or leaves out a scenario that failed in one.
# Usage: sh scripts/check-eval-claims.sh [repo-root]   (default: the repository this script is in)
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
cd "$root"
bad=0
files=$(ls eval/scenarios | wc -l | tr -d ' ')
rows=$(grep -c '^| `s[0-9][0-9]-' eval/README.md || true)
claimed=$(sed -n 's/.*It has \([0-9][0-9]*\) scenarios.*/\1/p' README.md | head -n 1)
[ -n "$claimed" ] || { echo "FAIL README.md has no 'It has N scenarios' sentence" >&2; exit 1; }
[ "$claimed" = "$files" ] || { echo "FAIL README says $claimed scenarios, eval/scenarios has $files"; bad=1; }
[ "$rows" = "$files" ] || { echo "FAIL eval/README.md lists $rows scenarios, eval/scenarios has $files"; bad=1; }
runs=$(grep -c '^| 20[0-9][0-9]-' eval/RESULTS.md || true)
if [ "$runs" -gt 0 ] && grep -qi 'no pass rates are published' README.md; then
  echo "FAIL README says no results are published, eval/RESULTS.md has $runs run(s)"; bad=1
fi
# A recorded run with a failure must not be left out of the README. Every scenario
# named in a row where passed < total has to appear in README.md as its id (s20).
ids=$(grep '^| 20[0-9][0-9]-' eval/RESULTS.md | awk -F'|' '{
  split($6, a, "/"); gsub(/ /, "", a[1]); gsub(/ /, "", a[2]);
  if (a[1] + 0 < a[2] + 0) { n = split($7, b, " "); for (i = 1; i <= n; i++) print substr(b[i], 1, 3) } }' | sort -u)
for id in $ids; do
  grep -q "$id" README.md || { echo "FAIL README.md does not mention $id, which failed in a recorded run"; bad=1; }
done
[ "$bad" = 0 ] || exit 1
echo "eval claims ok: $files scenarios, $runs recorded run(s)"
