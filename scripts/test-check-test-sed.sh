#!/bin/sh
# Tests scripts/check-test-sed.sh: this repository passes, and each GNU-only form in a copy fails.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
runs=0; fail=0
chk() { # label want-rc
  runs=$((runs + 1)); sh "$here/check-test-sed.sh" "$tmp" >"$tmp/out" 2>&1 && rc=0 || rc=$?
  [ "$rc" = "$2" ] && echo "ok: $1" || { fail=$((fail + 1)); echo "FAIL: $1 (rc=$rc)"; }; }
mkdir -p "$tmp/scripts"
printf '#!/bin/sh\nsed s/a/b/ f > g\n# sed -i is banned\n' > "$tmp/scripts/ok.sh"; chk "clean script passes" 0
printf 'sed -i s/a/b/ f\n' > "$tmp/scripts/bad.sh"; chk "sed -i fails" 1
printf 'sed -i.bak s/a/b/ f\n' > "$tmp/scripts/bad.sh"; chk "sed -i.bak fails" 1
printf "sed '0,/a/s//b/' f\n" > "$tmp/scripts/bad.sh"; chk "0,/re/ address fails" 1
printf 'sedi() { sed "$@" "$f" > n; }\nsedi s/a/b/ f\n' > "$tmp/scripts/bad.sh"; chk "sedi helper passes" 0
rm "$tmp/scripts/bad.sh"; rm "$tmp/scripts/ok.sh"; chk "empty scripts folder fails" 1
sh "$here/check-test-sed.sh" >/dev/null && { runs=$((runs + 1)); echo "ok: this repository passes"; } || { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: repository"; }
echo "check-test-sed tests: $runs run, $((runs - fail)) passed, $fail failed"
[ "$fail" = 0 ]
