#!/bin/sh
# Tests scripts/check-skill-size.sh, then runs it on this repository.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }

head -c 1000 /dev/zero | tr '\0' 'a' > "$tmp/s.md"
out=$(sh "$here/check-skill-size.sh" "$tmp/s.md" 1000 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 0 ] && echo "$out" | grep -q 'SKILL.md 1000 bytes (about 250 tokens)'; } && ok "at the ceiling passes" || no "at ceiling (rc=$rc: $out)"

out=$(sh "$here/check-skill-size.sh" "$tmp/s.md" 999 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'TOO LARGE'; } && ok "one byte over fails" || no "over (rc=$rc: $out)"

out=$(sh "$here/check-skill-size.sh" "$tmp/none.md" 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'not a file'; } && ok "missing file fails" || no "missing (rc=$rc: $out)"

out=$(sh "$here/check-skill-size.sh" "$tmp/s.md" abc 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'ceiling must be a number'; } && ok "bad ceiling fails" || no "bad ceiling (rc=$rc: $out)"

out=$(sh "$here/check-skill-size.sh" 2>&1) && rc=0 || rc=$?
[ "$rc" = 0 ] && ok "this repository is under the ceiling ($out)" || no "repository (rc=$rc: $out)"

# docs/teams.md must state the same ceiling and a size within 10 percent of the file.
c=$(sed -n 's/^ceiling=\${2:-\([0-9]*\)}$/\1/p' "$here/check-skill-size.sh")
grep -q "$c bytes" "$here/../docs/teams.md" && ok "teams.md names the ceiling $c" || no "teams.md does not name the ceiling $c bytes"
b=$(wc -c < "$here/../save-point/SKILL.md" | tr -d ' ')
k=$(sed -n 's/.*SKILL.md. is about \([0-9]*\) KB.*/\1/p' "$here/../docs/teams.md" | head -1)
{ [ -n "$k" ] && [ $((k * 1000)) -ge $((b * 9 / 10)) ] && [ $((k * 1000)) -le $((b * 11 / 10)) ]; } && ok "teams.md size ($k KB) matches the file ($b bytes)" || no "teams.md size '$k' does not match $b bytes"

echo "$runs checks, $fail failed"
[ "$fail" = 0 ]
