#!/bin/sh
# Tests scripts/check-contributing.sh on fixtures, then on this repository.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }

N='Issues here are public.'
mk() { rm -rf "$tmp/r"; mkdir -p "$tmp/r/scripts" "$tmp/r/.github/ISSUE_TEMPLATE"; : > "$tmp/r/scripts/test-a.sh"; : > "$tmp/r/scripts/test-b.sh"; printf '%s\n%s\n' "$1" "$N" > "$tmp/r/CONTRIBUTING.md"; printf '%s\n' "$N" > "$tmp/r/.github/ISSUE_TEMPLATE/a.md"; printf '%s\n' "$N" > "$tmp/r/.github/ISSUE_TEMPLATE/b.md"; }
run() { out=$(sh "$here/check-contributing.sh" "$tmp/r" 2>&1) && rc=0 || rc=$?; }

mk 'Read AGENTS.md. Branch from `dev`. Run test-a.sh and test-b.sh.'
run
{ [ "$rc" = 0 ] && echo "$out" | grep -q 'ok (2 test'; } && ok "complete file passes" || no "complete file (rc=$rc: $out)"

mk 'Branch from `dev`. Run test-a.sh and test-b.sh.'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'MISSING AGENTS.md'; } && ok "no AGENTS.md fails" || no "no AGENTS.md (rc=$rc: $out)"

mk 'Read AGENTS.md. Run test-a.sh and test-b.sh.'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'MISSING dev'; } && ok "no dev rule fails" || no "no dev rule (rc=$rc: $out)"

mk 'Read AGENTS.md. Branch from `dev`. Run test-a.sh.'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'MISSING test script test-b.sh'; } && ok "omitted test script fails" || no "omitted script (rc=$rc: $out)"

mk 'Read AGENTS.md. Branch from `dev`. Run test-a.sh and test-b.sh.'
echo 'no notice here' > "$tmp/r/.github/ISSUE_TEMPLATE/b.md"
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'MISSING public-issue notice in b.md' && ! echo "$out" | grep -q 'in a.md'; } && ok "template without notice fails" || no "template notice (rc=$rc: $out)"

mk 'Read AGENTS.md. Branch from `dev`. Run test-a.sh and test-b.sh.'
printf 'Read AGENTS.md. Branch from `dev`. Run test-a.sh and test-b.sh.\n' > "$tmp/r/CONTRIBUTING.md"
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'MISSING public-issue notice in CONTRIBUTING.md'; } && ok "CONTRIBUTING without notice fails" || no "contributing notice (rc=$rc: $out)"

mk 'Read AGENTS.md. Branch from `dev`. Run test-a.sh and test-b.sh.'
rm -rf "$tmp/r/.github"
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'MISSING issue templates'; } && ok "no templates fails" || no "no templates (rc=$rc: $out)"

rm -f "$tmp/r/CONTRIBUTING.md"
sh "$here/check-contributing.sh" "$tmp/r" >/dev/null 2>&1 && no "no file must fail" || ok "missing CONTRIBUTING.md fails"

rm -rf "$tmp/r"; mkdir -p "$tmp/r/scripts"; echo 'AGENTS.md `dev`' > "$tmp/r/CONTRIBUTING.md"
sh "$here/check-contributing.sh" "$tmp/r" >/dev/null 2>&1 && no "no scripts must fail" || ok "no test scripts fails"

out=$(sh "$here/check-contributing.sh" 2>&1) && ok "this repository passes ($out)" || no "this repository ($out)"

echo "check-contributing tests: $runs run, $((runs - fail)) passed, $fail failed"
[ "$fail" = 0 ]
