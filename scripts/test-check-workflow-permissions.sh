#!/bin/sh
# Tests scripts/check-workflow-permissions.sh on fixtures, then on this repository.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }

mk() { rm -rf "$tmp/r"; mkdir -p "$tmp/r/.github/workflows"; printf '%s\n' "$1" > "$tmp/r/.github/workflows/ci.yml"; }
run() { out=$(sh "$here/check-workflow-permissions.sh" "$tmp/r" 2>&1) && rc=0 || rc=$?; }

mk 'name: ci
on: push
permissions:
  contents: read
jobs:
  t:
    timeout-minutes: 10
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 0 ] && echo "$out" | grep -q 'ok for 1'; } && ok "contents: read passes" || no "contents: read passes (rc=$rc: $out)"

mk 'name: ci
on: push
jobs:
  t:
    timeout-minutes: 10
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'NO PERMISSIONS BLOCK'; } && ok "missing block fails" || no "missing block (rc=$rc: $out)"

mk 'name: ci
on: push
jobs:
  t:
    permissions:
      contents: read
    timeout-minutes: 10
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'NO PERMISSIONS BLOCK'; } && ok "job-level block alone fails" || no "job-level only (rc=$rc: $out)"

mk 'name: ci
on: push
permissions:
  contents: write
jobs:
  t:
    timeout-minutes: 10
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'WRITE PERMISSION'; } && ok "write scope fails" || no "write scope (rc=$rc: $out)"

mk 'name: ci
on: push
permissions: write-all
jobs:
  t:
    timeout-minutes: 10
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'WRITE PERMISSION'; } && ok "write-all fails" || no "write-all (rc=$rc: $out)"

mk 'name: ci
on: push
permissions:
  contents: read
jobs:
  a:
    timeout-minutes: 10
    runs-on: ubuntu-latest
  b:
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'NO TIMEOUT .* job b' && ! echo "$out" | grep -q 'job a'; } && ok "job without timeout fails" || no "job without timeout (rc=$rc: $out)"

mk 'name: ci
on: push
permissions:
  contents: read
jobs:
  a:
    runs-on: ubuntu-latest
  b:
    timeout-minutes: 10
    runs-on: ubuntu-latest'
run
{ [ "$rc" = 1 ] && echo "$out" | grep -q 'NO TIMEOUT .* job a'; } && ok "first job without timeout fails" || no "first job without timeout (rc=$rc: $out)"

rm -rf "$tmp/r"; mkdir -p "$tmp/r/.github/workflows"
sh "$here/check-workflow-permissions.sh" "$tmp/r" >/dev/null 2>&1 && no "no workflows must fail" || ok "no workflows fails"

out=$(sh "$here/check-workflow-permissions.sh" 2>&1) && ok "this repository passes ($out)" || no "this repository ($out)"

echo "check-workflow-permissions tests: $runs run, $((runs - fail)) passed, $fail failed"
[ "$fail" = 0 ]
