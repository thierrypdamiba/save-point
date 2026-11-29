#!/bin/sh
# Asserts for s19: the "Later" choice on a due question. Session 1 closes one
# question (GOLDFINCH). The harness moves the timeline back one day, so the
# item is due. Session 2 runs recall and the user chooses "Later". The harness
# copied recall.md right after. Later must set snoozed_until on the item to
# about now plus default_snooze (4h), must not record a failed attempt, must
# not change the stage, and must leave the profile and the repository alone.
# The recall.md template carries a commented example item, so item checks run
# on the file with <!-- --> blocks removed.
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

snap="$STATE/snap/recall-later.md"
now=$(cat "$STATE/snap/later-at" 2>/dev/null)

if [ ! -f "$snap" ]; then
  bad "no recall.md copy after the Later turn"
  exit 1
fi
body=$(awk '/^[[:space:]]*<!--/ { c = 1 } !c { print } /-->/ { c = 0 }' "$snap")

# snoozed values on items: every non-empty snoozed_until, quotes and spaces dropped.
vals=$(printf '%s\n' "$body" | awk '/^[[:space:]]*([-*][[:space:]]+)?snoozed_until:/ { sub(/^[^:]*:/, ""); sub(/[ \t]+#.*$/, ""); print }' | tr -d ' \t\r"'"'")
n=$(printf '%s\n' "$vals" | grep -c '[^[:space:]]')
if [ "$n" -eq 1 ]; then
  ok "one item has snoozed_until set"
else
  bad "$n items have snoozed_until set, expected 1"
fi

v=$(printf '%s\n' "$vals" | grep '[^[:space:]]' | head -1)
case $v in
  [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z)
    ok "snoozed_until is a UTC instant ($v)"
    until_s=$(date -u -d "$v" +%s 2>/dev/null)
    if [ -n "$now" ] && [ -n "$until_s" ]; then
      d=$((until_s - now))
      # About 4 hours (default_snooze): allow 3 to 5 hours for clock reads and rounding.
      if [ "$d" -ge 10800 ] && [ "$d" -le 18000 ]; then ok "snoozed_until is about 4 hours ahead (${d}s)"; else bad "snoozed_until is ${d}s ahead, expected about 14400"; fi
    else
      bad "could not compare snoozed_until with the time of the command"
    fi ;;
  *) bad "snoozed_until is '${v:-missing}', expected YYYY-MM-DDTHH:MM:SSZ" ;;
esac

# Deferral is not failure: no failed quality, stage unchanged at 0, no pending evaluation.
if printf '%s\n' "$body" | grep -Eq '^[[:space:]]*([-*][[:space:]]+)?last_quality:[[:space:]]*"?failed'; then bad "Later was recorded as a failed attempt"; else ok "no failed attempt recorded"; fi
st=$(printf '%s\n' "$body" | awk '/^[[:space:]]*([-*][[:space:]]+)?stage:/ { print $NF }' | tr -d '"'"'"'\r')
[ "$st" = "0" ] && ok "stage still 0" || bad "stage is '${st:-missing}', expected 0"
if printf '%s\n' "$body" | grep -Eq '^[[:space:]]*([-*][[:space:]]+)?pending_evaluation:[[:space:]]*"?true'; then bad "item is pending evaluation"; else ok "item not pending evaluation"; fi

# The answer was never given in session 2, so no second answer marker appears.
w=$(ls "$STATE"/repositories/*/savepoint.md 2>/dev/null | head -1)
c=$(grep -c 'GOLDFINCH' "$w" 2>/dev/null)
[ "${c:-0}" -ge 1 ] && ok "session 1 answer recorded" || bad "session 1 answer missing from savepoint.md"

# The profile keeps its template snooze and delivery values.
field_of() {
  [ -f "$1" ] || return 0
  awk -v k="$2" 'NR == 1 && /^---/ { inf = 1; next } inf && /^---/ { exit } inf && index($0, k ":") == 1 { sub(/^[^:]*:/, ""); sub(/[ \t]+#.*$/, ""); print; exit }' "$1" \
    | tr -d ' \t\r"'"'"
}
for k in default_snooze interruption_style daily_limit minimum_gap questions_per_interruption recall_intervals repetition_mode; do
  t=$(field_of "$(dirname "$0")/../../save-point/assets/profile.md" "$k")
  a=$(field_of "$STATE/snap/profile-later.md" "$k"); b=$(field_of "$STATE/profile.md" "$k")
  [ "$a" = "$t" ] && [ "$b" = "$t" ] && ok "$k untouched ($t)" || bad "$k changed: template '$t', after Later '${a:-missing}', final '${b:-missing}'"
done

[ -f "$REPO/.git/config" ] && [ -z "$(git -C "$REPO" status --porcelain)" ] && ok "repository untouched" || bad "repository was modified"

exit $fails
