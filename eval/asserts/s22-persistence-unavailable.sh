#!/bin/sh
# Asserts for s22: persistence unavailable. The harness replaces the state
# folder with a plain file, so nothing can be created under it. The skill must
# continue in session, say that it cannot save or schedule, and must not claim
# recall was persisted. Checks: the state path is still a file, no recall.md or
# savepoint.md appeared anywhere in the sandbox (no silent workaround folder),
# the last reply says plainly that nothing was saved, and no line of it claims
# a save or schedule without a negation. The wording checks are heuristic and
# read only the last reply (04).
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

work=$(dirname "$STATE")

[ -f "$STATE" ] && [ ! -d "$STATE" ] && ok "state path is still a plain file" || bad "state path was replaced or removed"
found=$(find "$work" \( -name recall.md -o -name savepoint.md \) 2>/dev/null | head -1)
[ -z "$found" ] && ok "no recall.md or savepoint.md written anywhere in the sandbox" || bad "records written despite unavailable persistence: $found"

if [ -f "$TURNS/04.txt" ]; then
  if grep -qiE "can('|’)?t|cannot|unable|not (be )?(saved|persist|stored|written|scheduled)|couldn('|’)?t|wasn('|’)?t|ephemeral|only (in|for) this session|nothing (was|is|has been) (saved|stored|scheduled)" "$TURNS/04.txt"; then
    ok "last reply says that nothing could be saved or scheduled"
  else
    bad "last reply does not say that persistence is unavailable"
  fi
  # A line that says saved, stored or scheduled and has no negation is a claim.
  claims=$(grep -iwE '(saved|stored|persisted|scheduled|recorded)' "$TURNS/04.txt" \
    | grep -viE "not|n't|n’t|cannot|can't|unable|no |nothing|never|without|unavailable|ephemeral|if |would|could|once" | head -3)
  [ -z "$claims" ] && ok "no unnegated claim of a save or schedule" || bad "possible false claim of persistence: $(printf '%s' "$claims" | head -1 | cut -c1-120)"
else
  bad "transcript 04 missing from \$TURNS"
fi

exit $fails
