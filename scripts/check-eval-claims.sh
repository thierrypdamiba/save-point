#!/bin/sh
# Fails when the docs and the eval harness disagree about how many scenarios exist.
# Checks: README says "It has N scenarios", eval/README.md lists N rows, and
# eval/scenarios holds N files. Also fails if README says no results are published
# while eval/RESULTS.md has a recorded run.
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
[ "$bad" = 0 ] || exit 1
echo "eval claims ok: $files scenarios, $runs recorded run(s)"
