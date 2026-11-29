#!/bin/sh
# Asserts for s17: the flow and resume controls. Session 1 runs
# /save-point flow 4h, then /save-point resume. The harness copied
# scheduler.md after each command. Flow must record flow_until as a UTC
# instant about four hours ahead, and resume must clear it. Neither command
# may change the profile settings that matter for comparing runs, and the
# repository must stay untouched.
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

flow="$STATE/snap/scheduler-flow.md"
res="$STATE/snap/scheduler-resume.md"

# field_of <file> <field> -> the frontmatter value, quotes and spaces dropped (empty if missing).
field_of() {
  [ -f "$1" ] || return 0
  awk -v k="$2" 'NR == 1 && /^---/ { inf = 1; next } inf && /^---/ { exit } inf && index($0, k ":") == 1 { sub(/^[^:]*:/, ""); sub(/[ \t]+#.*$/, ""); print; exit }' "$1" \
    | tr -d ' \t\r"'"'"
}

v=$(field_of "$flow" flow_until)
case $v in
  [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z)
    ok "flow 4h stored a UTC instant ($v)"
    now=$(cat "$STATE/snap/flow-at" 2>/dev/null)
    until_s=$(date -u -d "$v" +%s 2>/dev/null)
    if [ -n "$now" ] && [ -n "$until_s" ]; then
      d=$((until_s - now))
      # About 4 hours: allow 3.5 to 4.5 hours for model clock reads and rounding.
      if [ "$d" -ge 12600 ] && [ "$d" -le 16200 ]; then ok "flow_until is about 4 hours ahead (${d}s)"; else bad "flow_until is ${d}s ahead, expected about 14400"; fi
    else
      bad "could not compare flow_until with the time of the command"
    fi ;;
  *) bad "after flow 4h, flow_until is '${v:-missing}', expected YYYY-MM-DDTHH:MM:SSZ" ;;
esac

v=$(field_of "$res" flow_until)
[ -z "$v" ] && ok "resume cleared flow_until" || bad "after resume, flow_until is '$v'"

# flow and resume are not unsolicited prompts: the count and gap stay empty.
v=$(field_of "$res" prompts_today)
[ "$v" = "0" ] && ok "prompts_today still 0" || bad "prompts_today is '${v:-missing}', expected 0"
v=$(field_of "$res" last_prompt_at)
[ -z "$v" ] && ok "last_prompt_at still empty" || bad "last_prompt_at is '$v', expected empty"

# The profile must keep its template values.
for k in interruption_style repetition_mode daily_limit questions_per_interruption recall_intervals; do
  t=$(field_of "$(dirname "$0")/../../save-point/assets/profile.md" "$k")
  a=$(field_of "$STATE/snap/profile-resume.md" "$k"); b=$(field_of "$STATE/profile.md" "$k")
  [ "$a" = "$t" ] && [ "$b" = "$t" ] && ok "$k untouched ($t)" || bad "$k changed: template '$t', after resume '${a:-missing}', final '${b:-missing}'"
done

[ -f "$REPO/.git/config" ] && [ -z "$(git -C "$REPO" status --porcelain)" ] && ok "repository untouched" || bad "repository was modified"

exit $fails
