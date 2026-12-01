#!/bin/sh
# Asserts for s21: /save-point start --diff quizzes only on the change.
# The harness commits one change to src/worker.js (drainWithTimeout) on top of
# the initial commit, so the default ref (HEAD~1) selects exactly that change.
# The one question must be built from the changed file. The recall item must
# cite src/worker.js, and the question reply must name the changed function.
# The repository must be untouched. Wording is not asserted beyond the name of
# the function the commit added.
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

strip() { sed -e 's/<!--.*-->//g' -e '/<!--/,/-->/d' "$1"; }
r=$(ls "$STATE"/repositories/*/recall.md 2>/dev/null | head -1)

if [ -z "$r" ]; then
  bad "no recall.md, so no question was recorded"
else
  n=$(strip "$r" | grep -cE '^## q[0-9]+')
  [ "$n" -eq 1 ] && ok "exactly one recall item" || bad "$n recall items, expected 1"
  if strip "$r" | grep -E '^- source_paths:' | grep -q 'worker\.js'; then ok "item cites src/worker.js, the changed file"; else bad "item does not cite src/worker.js"; fi
fi

if [ -f "$TURNS/02.txt" ] && grep -q 'drainWithTimeout' "$TURNS/02.txt"; then
  ok "the question names the changed function"
else
  bad "the question reply does not name drainWithTimeout"
fi

[ "$(git -C "$REPO" log --oneline | wc -l)" -eq 2 ] && [ -z "$(git -C "$REPO" status --porcelain)" ] && ok "repository untouched after the harness commit" || bad "repository was modified"

exit $fails
