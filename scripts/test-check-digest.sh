#!/bin/sh
# Tests scripts/check-digest.sh, then runs it on this repository.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }

seq 1 59 > "$tmp/d.md"
out=$(sh "$here/check-digest.sh" "$tmp/d.md" 2>&1) && rc=0 || rc=$?
[ "$rc" = 0 ] && ok "59 lines passes" || no "59 lines (rc=$rc: $out)"

seq 1 60 > "$tmp/d.md"
out=$(sh "$here/check-digest.sh" "$tmp/d.md" 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'TOO LONG'; } && ok "60 lines fails" || no "60 lines (rc=$rc: $out)"

out=$(sh "$here/check-digest.sh" "$tmp/none.md" 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'not a file'; } && ok "missing file fails" || no "missing (rc=$rc: $out)"

out=$(sh "$here/check-digest.sh" "$tmp/d.md" abc 2>&1) && rc=0 || rc=$?
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'must be a number'; } && ok "bad limit fails" || no "bad limit (rc=$rc: $out)"

out=$(sh "$here/check-digest.sh" 2>&1) && rc=0 || rc=$?
[ "$rc" = 0 ] && ok "this repository is within the limit ($out)" || no "repository (rc=$rc: $out)"

echo "$runs checks, $fail failed"
[ "$fail" = 0 ]
