#!/bin/sh
# Tests for check-sed-escapes.sh: the real repository passes, and each GNU-only escape fails.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
pass=0; fail=0
ok() { if [ "$1" = "$2" ]; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL: $3 (got $1, want $2)"; fi; }
run() { rc=0; sh "$here/check-sed-escapes.sh" "$tmp/r" >"$tmp/out" 2>&1 || rc=$?; echo $rc; }
mk() { rm -rf "$tmp/r"; mkdir -p "$tmp/r/save-point/scripts"; printf '#!/bin/sh\necho hi\n' > "$tmp/r/install.sh"; printf '#!/bin/sh\necho hi\n' > "$tmp/r/save-point/scripts/a.sh"; }

rc=0; sh "$here/check-sed-escapes.sh" "$here/.." >/dev/null 2>&1 || rc=$?; ok $rc 0 "real repository passes"
mk; ok "$(run)" 0 "clean copy passes"
for e in 's/\r$//' 's/[ \t]*$//' 's/a\nb/x/' 's/\s*$//' 's/\S/x/' 's/\w/x/' 's/a\+/x/' 's/a\?/x/' 's/a\|b/x/'; do
  mk; printf "x=\$(echo a | sed '%s')\n" "$e" >> "$tmp/r/save-point/scripts/a.sh"
  ok "$(run)" 1 "escape $e fails"
  rc=0; grep -q 'GNU-ONLY SED ESCAPE save-point/scripts/a.sh:' "$tmp/out" || rc=$?; ok $rc 0 "escape $e is named in the output"
done
mk; printf "x=\$(echo a | sed '%s')\n" 's/\r$//' >> "$tmp/r/install.sh"; ok "$(run)" 1 "install.sh is scanned"
mk; printf "# sed 's/\\\\r\$//' is explained here\n" >> "$tmp/r/save-point/scripts/a.sh"; ok "$(run)" 0 "comment line is skipped"
mk; printf "x=\$(echo a | sed -e 's/[[:space:]]*\$//' -e 's/\\\\(a\\\\)/\\\\1/')\n" >> "$tmp/r/save-point/scripts/a.sh"; ok "$(run)" 0 "classes and groups pass"
mk; printf "tab=\$(printf '\\\\t')\n" >> "$tmp/r/save-point/scripts/a.sh"; ok "$(run)" 0 "printf \\\\t outside sed passes"
rm -rf "$tmp/r"; mkdir -p "$tmp/r"; ok "$(run)" 1 "no scripts is an error"

echo "check-sed-escapes: $((pass + fail)) checks, $pass passed, $fail failed"
[ "$fail" -eq 0 ]
