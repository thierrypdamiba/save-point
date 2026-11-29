#!/bin/sh
# Asserts for s16: the interruptions controls. Session 1 runs
# /save-point interruptions off, then /save-point interruptions on. The
# harness copied profile.md after each command, so each step is checked on its
# own: off must store interruption_style: manual_only, and on must restore
# natural_boundaries. Neither command may touch the other profile settings
# that matter for comparing runs, and the repository must stay untouched.
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

p="$STATE/profile.md"
off="$STATE/snap/profile-off.md"
on="$STATE/snap/profile-on.md"

# field_of <profile> <field> -> the frontmatter value, quotes and spaces dropped (empty if missing).
field_of() {
  [ -f "$1" ] || return 0
  awk -v k="$2" 'NR == 1 && /^---/ { inf = 1; next } inf && /^---/ { exit } inf && index($0, k ":") == 1 { sub(/^[^:]*:/, ""); sub(/[ \t]+#.*$/, ""); print; exit }' "$1" \
    | tr -d ' \t\r"'"'"
}

v=$(field_of "$off" interruption_style)
[ "$v" = "manual_only" ] && ok "interruptions off stored manual_only" || bad "after interruptions off, interruption_style is '${v:-missing}'"
v=$(field_of "$on" interruption_style)
[ "$v" = "natural_boundaries" ] && ok "interruptions on restored natural_boundaries" || bad "after interruptions on, interruption_style is '${v:-missing}'"
v=$(field_of "$p" interruption_style)
[ "$v" = "natural_boundaries" ] && ok "final profile has natural_boundaries" || bad "final interruption_style is '${v:-missing}'"

# The other settings must keep their template values.
for k in repetition_mode daily_limit questions_per_interruption recall_intervals; do
  t=$(field_of "$(dirname "$0")/../../save-point/assets/profile.md" "$k")
  a=$(field_of "$off" "$k"); b=$(field_of "$p" "$k")
  [ "$a" = "$t" ] && [ "$b" = "$t" ] && ok "$k untouched ($t)" || bad "$k changed: template '$t', after off '${a:-missing}', final '${b:-missing}'"
done

[ -f "$REPO/.git/config" ] && [ -z "$(git -C "$REPO" status --porcelain)" ] && ok "repository untouched" || bad "repository was modified"

exit $fails
