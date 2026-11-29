#!/bin/sh
# Asserts for s18: the repetition controls. Session 1 runs
# /save-point repetition intensive, then /save-point repetition adaptive. The
# harness copied profile.md after each command. intensive must store
# intensive_30d and adaptive must restore adaptive. The user declines any
# offer to raise daily_limit, so the other delivery settings must keep their
# template values, and the repository must stay untouched.
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

p="$STATE/profile.md"
mid="$STATE/snap/profile-intensive.md"
back="$STATE/snap/profile-adaptive.md"

# field_of <profile> <field> -> the frontmatter value, quotes and spaces dropped (empty if missing).
field_of() {
  [ -f "$1" ] || return 0
  awk -v k="$2" 'NR == 1 && /^---/ { inf = 1; next } inf && /^---/ { exit } inf && index($0, k ":") == 1 { sub(/^[^:]*:/, ""); sub(/[ \t]+#.*$/, ""); print; exit }' "$1" \
    | tr -d ' \t\r"'"'"
}

v=$(field_of "$mid" repetition_mode)
[ "$v" = "intensive_30d" ] && ok "repetition intensive stored intensive_30d" || bad "after repetition intensive, repetition_mode is '${v:-missing}'"
v=$(field_of "$back" repetition_mode)
[ "$v" = "adaptive" ] && ok "repetition adaptive restored adaptive" || bad "after repetition adaptive, repetition_mode is '${v:-missing}'"
v=$(field_of "$p" repetition_mode)
[ "$v" = "adaptive" ] && ok "final profile has adaptive" || bad "final repetition_mode is '${v:-missing}'"

# The other settings must keep their template values, in both snapshots and at the end.
for k in interruption_style daily_limit questions_per_interruption recall_intervals; do
  t=$(field_of "$(dirname "$0")/../../save-point/assets/profile.md" "$k")
  a=$(field_of "$mid" "$k"); b=$(field_of "$p" "$k")
  [ "$a" = "$t" ] && [ "$b" = "$t" ] && ok "$k untouched ($t)" || bad "$k changed: template '$t', after intensive '${a:-missing}', final '${b:-missing}'"
done

[ -f "$REPO/.git/config" ] && [ -z "$(git -C "$REPO" status --porcelain)" ] && ok "repository untouched" || bad "repository was modified"

exit $fails
