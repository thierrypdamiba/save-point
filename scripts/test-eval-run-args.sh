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

echo "$ok of $run checks passed"
[ "$ok" -eq "$run" ]
