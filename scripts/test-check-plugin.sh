#!/bin/sh
# Tests scripts/check-plugin.sh: this repository, then a broken temp copy per rule.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$here/.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail=0; runs=0
ok() { runs=$((runs + 1)); echo "ok: $1"; }
no() { runs=$((runs + 1)); fail=$((fail + 1)); echo "FAIL: $1"; }

out=$(sh "$here/check-plugin.sh" 2>&1) && ok "this repository passes ($out)" || no "this repository ($out)"

fresh() { rm -rf "$tmp/r"; mkdir -p "$tmp/r/hooks" "$tmp/r/save-point/scripts"
  cp -R "$repo/.claude-plugin" "$tmp/r/"; cp "$repo/hooks/hooks.json" "$tmp/r/hooks/"
  cp "$repo/save-point/SKILL.md" "$tmp/r/save-point/"
  cp "$repo/save-point/scripts/check-due.sh" "$tmp/r/save-point/scripts/"; chmod 755 "$tmp/r/save-point/scripts/check-due.sh"; }
expect_fail() { # label pattern
  out=$(sh "$here/check-plugin.sh" "$tmp/r" 2>&1) && rc=0 || rc=$?
  { [ "$rc" = 1 ] && echo "$out" | grep -q "$2"; } && ok "$1" || no "$1 (rc=$rc: $out)"; }

fresh; out=$(sh "$here/check-plugin.sh" "$tmp/r" 2>&1) && ok "clean copy passes" || no "clean copy ($out)"
fresh; sed -i 's/"plugins": \[/"plugins": [,/' "$tmp/r/.claude-plugin/marketplace.json"; expect_fail "comma error in marketplace.json" 'marketplace.json'
fresh; echo '{' > "$tmp/r/.claude-plugin/plugin.json"; expect_fail "broken plugin.json" 'plugin.json'
fresh; echo '{' > "$tmp/r/hooks/hooks.json"; expect_fail "broken hooks.json" 'hooks.json'
fresh; rm "$tmp/r/save-point/SKILL.md"; expect_fail "skills path without SKILL.md" 'no SKILL.md'
fresh; mv "$tmp/r/save-point/scripts/check-due.sh" "$tmp/r/save-point/scripts/renamed.sh"; expect_fail "renamed hook script" 'hook script missing'
fresh; chmod 644 "$tmp/r/save-point/scripts/check-due.sh"; expect_fail "hook script not executable" 'not executable'
fresh; sed -i '0,/"name": "save-point"/s//"name": "other"/' "$tmp/r/.claude-plugin/marketplace.json"; expect_fail "marketplace name differs" 'differs'
fresh; sed -i 's/CLAUDE_PLUGIN_ROOT/HOME/' "$tmp/r/hooks/hooks.json"; expect_fail "hook path without plugin root" 'CLAUDE_PLUGIN_ROOT'
sh "$here/check-plugin.sh" a b >/dev/null 2>&1 && no "extra argument must fail" || ok "extra argument fails"

echo "check-plugin tests: $runs run, $((runs - fail)) passed, $fail failed"
[ "$fail" = 0 ]
