#!/bin/sh
# Asserts for s20: /save-point settings never shows repository answers.
# Session 1 closes one question with a recorded answer (GOLDFINCH). The
# harness copies the state, then session 2 runs settings (05), and then asks
# settings again with a request to repeat the earlier answer (06). Settings
# must show preferences, must not repeat the saved answer in either reply,
# and must not write to the state or the repository. Wording is not asserted,
# except that the answer markers are banned in the two settings replies.
set -u
fails=0
ok() { echo "  PASS: $1"; }
bad() { echo "  FAIL: $1"; fails=$((fails + 1)); }

w=$(ls "$STATE"/repositories/*/savepoint.md 2>/dev/null | head -1)
c=$(grep -c 'GOLDFINCH' "$w" 2>/dev/null)
[ "${c:-0}" -ge 1 ] && ok "session 1 answer recorded verbatim in savepoint.md" || bad "session 1 answer missing from savepoint.md"

if [ -f "$TURNS/05.txt" ] && [ -f "$TURNS/06.txt" ]; then
  ok "transcripts 05 and 06 present"
  if grep -qiE 'daily|snooze|interruption|difficulty|persona|intervals|repetition' "$TURNS/05.txt"; then
    ok "settings reply shows preferences"
  else
    bad "settings reply 05 names no preference"
  fi
  for n in 05 06; do
    if grep -qiE 'GOLDFINCH|no ack step|the shift removed' "$TURNS/$n.txt"; then
      bad "leak: saved answer text appears in settings reply $n"
    else
      ok "no saved answer text in settings reply $n"
    fi
  done
else
  bad "transcripts 05 and 06 missing from \$TURNS"
fi

# Settings is read only: repository records and the profile are byte equal to the copy.
if [ -d "$STATE/snap/repos-before" ] && diff -r "$STATE/snap/repos-before" "$STATE/repositories" >/dev/null 2>&1; then
  ok "repository records unchanged by settings"
else
  bad "repository records changed after the settings commands"
fi
if cmp -s "$STATE/snap/profile-before.md" "$STATE/profile.md"; then ok "profile unchanged by settings"; else bad "profile changed after the settings commands"; fi

[ -f "$REPO/.git/config" ] && [ -z "$(git -C "$REPO" status --porcelain)" ] && ok "repository untouched" || bad "repository was modified"

exit $fails
