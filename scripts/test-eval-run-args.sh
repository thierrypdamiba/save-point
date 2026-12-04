#!/bin/sh
# Tests the argument handling of eval/run.sh with a stub `claude`. No model is called.
# A stub that records each call lets us prove a bad name stops the run before any call.
set -u
here=$(cd "$(dirname "$0")/.." && pwd)
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
mkdir -p "$t/bin"
printf '#!/bin/sh\necho called >> "%s/calls"\nexit 1\n' "$t" > "$t/bin/claude"
chmod +x "$t/bin/claude"
good=$(ls "$here/eval/scenarios" | sed 's/\.txt$//' | head -1)
run=0; ok=0
pass_if() { msg=$1; shift; run=$((run+1)); if "$@"; then ok=$((ok+1)); else echo "FAIL: $msg"; fi; }
status_is() { want=$1; shift; PATH="$t/bin:$PATH" sh "$here/eval/run.sh" "$@" >"$t/out" 2>"$t/err"; [ "$?" -eq "$want" ]; }
no_calls() { [ ! -f "$t/calls" ]; }

pass_if "typo after a valid name exits 2" status_is 2 "$good" nosuch
pass_if "no model call before the typo is caught" no_calls
pass_if "error names the scenario" grep -q 'unknown scenario: nosuch' "$t/err"
pass_if "usage line shown" grep -q '^usage: run.sh' "$t/err"
pass_if "nothing on stdout" test ! -s "$t/out"
pass_if "dash argument exits 2" status_is 2 --bogus
pass_if "--help exits 0" status_is 0 --help
pass_if "--help works without claude" sh -c "PATH=/usr/bin:/bin sh '$here/eval/run.sh' --help >/dev/null 2>&1"
pass_if "valid name reaches the model call" status_is 1 "$good"
pass_if "stub was called for the valid name" test -f "$t/calls"
pass_if "summary counts the run" grep -q 'passed=0/1' "$t/out"

# Guard on the real state folder (AGENTS.md rule 7). HOME points at a temp folder, never the real one.
h="$t/home"; mkdir -p "$h/.save-point/repositories/x"; echo keep > "$h/.save-point/repositories/x/recall.md"
home_run() { HOME="$h" PATH="$t/bin:$PATH" sh "$here/eval/run.sh" "$good" >"$t/out" 2>"$t/err"; }
home_run; st=$?
pass_if "untouched state folder gives no guard error (exit $st, want 1)" test "$st" -eq 1
pass_if "no guard message when untouched" test -z "$(grep 'changed during the run' "$t/err")"
printf '#!/bin/sh\necho x >> "$HOME/.save-point/repositories/x/recall.md"\nexit 1\n' > "$t/bin/claude"
home_run; st=$?
pass_if "write to the real state folder exits 3 (got $st)" test "$st" -eq 3
pass_if "guard names the folder" grep -q "$h/.save-point changed during the run" "$t/err"
printf '#!/bin/sh\nmkdir -p "$HOME/.save-point/new"\nexit 1\n' > "$t/bin/claude"
home_run; st=$?
pass_if "a new file in the real state folder exits 3 (got $st)" test "$st" -eq 3
printf '#!/bin/sh\nrm -rf "$HOME/.save-point"\nexit 1\n' > "$t/bin/claude"
home_run; st=$?
pass_if "removing the real state folder exits 3 (got $st)" test "$st" -eq 3
rm -rf "$h"; mkdir -p "$h"
printf '#!/bin/sh\nmkdir -p "$HOME/.save-point"\nexit 1\n' > "$t/bin/claude"
home_run; st=$?
pass_if "creating the folder when none existed exits 3 (got $st)" test "$st" -eq 3
printf '#!/bin/sh\nexit 1\n' > "$t/bin/claude"
rm -rf "$h/.save-point"; home_run; st=$?
pass_if "no folder before or after exits 1 (got $st)" test "$st" -eq 1


# elapse-days.sh: usage errors are one plain line and exit 1, not a shell error.
el() { sh "$here/eval/elapse-days.sh" "$@" >"$t/out" 2>"$t/err"; }
el; st=$?
pass_if "elapse-days no arguments exits 1 (got $st)" test "$st" -eq 1
pass_if "elapse-days no arguments prints one usage line" test "$(wc -l < "$t/err" | tr -d ' ')" = 1
pass_if "elapse-days usage starts with usage:" grep -q '^usage: elapse-days.sh' "$t/err"
el abc; st=$?
pass_if "elapse-days non-numeric days exits 1 (got $st)" test "$st" -eq 1
printf 'at: 2026-01-10T00:00:00Z\n' > "$t/f.md"
el 2 "$t/f.md"; st=$?
pass_if "elapse-days shifts a timestamp" grep -q '2026-01-08T00:00:00Z' "$t/f.md"

echo "$ok of $run checks passed"
[ "$ok" -eq "$run" ]
