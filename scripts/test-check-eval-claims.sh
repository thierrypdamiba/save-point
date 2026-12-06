#!/bin/sh
# Tests scripts/check-eval-claims.sh on fixtures, then on this repository.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }

mkfix() {
  rm -rf "$tmp/r"; mkdir -p "$tmp/r/eval/scenarios"
  : > "$tmp/r/eval/scenarios/s01-a.txt"; : > "$tmp/r/eval/scenarios/s02-b.txt"
  printf 'It has 2 scenarios now.\n' > "$tmp/r/README.md"
  printf '| `s01-a` | x |\n| `s02-b` | y |\n' > "$tmp/r/eval/README.md"
  printf '| 2026-01-01 | default | 1 | abc | 2/2 | s01-a s02-b | r.log |\n' > "$tmp/r/eval/RESULTS.md"
}
chk() { out=$(sh "$here/check-eval-claims.sh" "$tmp/r" 2>&1) && rc=0 || rc=$?; }

mkfix; chk
{ [ "$rc" = 0 ] && echo "$out" | grep -q 'ok: 2 scenarios, 1 recorded'; } && ok "consistent fixture passes" || no "consistent (rc=$rc: $out)"
mkfix; : > "$tmp/r/eval/scenarios/s03-c.txt"; chk
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'README says 2'; } && ok "extra scenario file fails" || no "extra file (rc=$rc: $out)"
mkfix; printf '| `s01-a` | x |\n' > "$tmp/r/eval/README.md"; chk
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'eval/README.md lists 1'; } && ok "missing table row fails" || no "missing row (rc=$rc: $out)"
mkfix; printf 'It has 2 scenarios. No pass rates are published yet.\n' > "$tmp/r/README.md"; chk
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'no results are published'; } && ok "stale no-results claim fails" || no "stale claim (rc=$rc: $out)"
mkfix; printf 'nothing\n' > "$tmp/r/README.md"; chk
[ "$rc" = 1 ] && ok "missing sentence fails" || no "missing sentence (rc=$rc: $out)"
mkfix; printf '| 2026-01-01 | default | 1 | abc | 1/2 | s01-a s02-b | r.log |\n' > "$tmp/r/eval/RESULTS.md"; chk
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'does not mention s01'; } && ok "failed scenario left out of README fails" || no "left out (rc=$rc: $out)"
printf 'It has 2 scenarios. s01 and s02 failed once.\n' > "$tmp/r/README.md"; chk
[ "$rc" = 0 ] && ok "failed scenarios named in README pass" || no "named (rc=$rc: $out)"
mkfix; printf '| 2026-01-01 | default | 1 | abc | 2/2 | s01-a s02-b | r.log |\n| 2026-01-02 | default | 1 | abd | 1/2 | s01-a s02-b | r.log |\n' > "$tmp/r/eval/RESULTS.md"; chk
[ "$rc" = 1 ] && ok "failure in a later row is found" || no "later row (rc=$rc: $out)"
chk() { out=$(sh "$here/check-eval-claims.sh" 2>&1) && rc=0 || rc=$?; }; chk
[ "$rc" = 0 ] && ok "this repository passes" || no "this repository (rc=$rc: $out)"
echo "$runs runs, $((runs - fail)) passed"
[ "$fail" = 0 ]
