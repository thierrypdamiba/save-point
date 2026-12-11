#!/bin/sh
# Tests scripts/check-agent-manifest.sh on broken copies, then on this repository.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }
src="$here/../save-point/agents/openai.yaml"
fresh() { rm -rf "$tmp/r"; mkdir -p "$tmp/r/save-point/agents"; cp "$src" "$tmp/r/save-point/agents/openai.yaml"; }
y="$tmp/r/save-point/agents/openai.yaml"
expect_fail() {
  out=$(sh "$here/check-agent-manifest.sh" "$tmp/r" 2>&1) && { no "$1 (passed)"; return; }
  echo "$out" | grep -q "$2" && ok "$1" || no "$1 (message: $out)"
}
fresh; sh "$here/check-agent-manifest.sh" "$tmp/r" >/dev/null 2>&1 && ok "copy of the real file passes" || no "copy of the real file"
fresh; rm "$y"; expect_fail "missing file" 'MISSING'
fresh; grep -v '^interface:' "$y" > "$y.n"; mv "$y.n" "$y"; expect_fail "no interface block" "interface:"
fresh; grep -v 'short_description' "$y" > "$y.n"; mv "$y.n" "$y"; expect_fail "short_description removed" 'short_description'
fresh; sed 's/display_name: "Save Point"/display_name: ""/' "$y" > "$y.n"; mv "$y.n" "$y"; expect_fail "empty display_name" 'display_name'
fresh; sed 's/display_name: "Save Point"/display_name: "Other"/' "$y" > "$y.n"; mv "$y.n" "$y"; expect_fail "wrong display_name" 'want'
fresh; sed 's/\$save-point/the skill/' "$y" > "$y.n"; mv "$y.n" "$y"; expect_fail "default_prompt without the skill name" 'save-point'
fresh; sed 's/^  default_prompt/\tdefault_prompt/' "$y" > "$y.n"; mv "$y.n" "$y"; expect_fail "tab indent" 'tab'
out=$(sh "$here/check-agent-manifest.sh" 2>&1) && ok "this repository passes ($out)" || no "this repository ($out)"
echo "check-agent-manifest tests: $runs run, $((runs - fail)) passed, $fail failed"
[ "$fail" = 0 ]
