#!/bin/sh
# Tests scripts/check-plugin.sh: this repository, then a broken temp copy per rule.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$here/.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
# In-place edit that BSD sed (macOS) and GNU sed both accept: sedi <expr> <file>.
sedi() { sed "$1" "$2" > "$2.new" && mv "$2.new" "$2"; }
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
fresh; sedi 's/"plugins": \[/"plugins": [,/' "$tmp/r/.claude-plugin/marketplace.json"; expect_fail "comma error in marketplace.json" 'marketplace.json'
fresh; echo '{' > "$tmp/r/.claude-plugin/plugin.json"; expect_fail "broken plugin.json" 'plugin.json'
fresh; echo '{' > "$tmp/r/hooks/hooks.json"; expect_fail "broken hooks.json" 'hooks.json'
fresh; rm "$tmp/r/save-point/SKILL.md"; expect_fail "skills path without SKILL.md" 'no SKILL.md'
fresh; mv "$tmp/r/save-point/scripts/check-due.sh" "$tmp/r/save-point/scripts/renamed.sh"; expect_fail "renamed hook script" 'hook script missing'
fresh; chmod 644 "$tmp/r/save-point/scripts/check-due.sh"; expect_fail "hook script not executable" 'not executable'
fresh; sedi '1,/"name": "save-point"/s/"name": "save-point"/"name": "other"/' "$tmp/r/.claude-plugin/marketplace.json"; expect_fail "marketplace name differs" 'differs'
fresh; sedi 's/CLAUDE_PLUGIN_ROOT/HOME/' "$tmp/r/hooks/hooks.json"; expect_fail "hook path without plugin root" 'CLAUDE_PLUGIN_ROOT'
fresh; sedi 's/"license"/"licence"/' "$tmp/r/.claude-plugin/plugin.json"
expect_fail "plugin.json without license" 'no license'
fresh; sedi 's/"homepage"/"homepag"/' "$tmp/r/.claude-plugin/plugin.json"; expect_fail "plugin.json without homepage" 'no homepage'
fresh; mkdir -p "$tmp/r/mcp-server"; cp "$repo/mcp-server/package.json" "$tmp/r/mcp-server/"
out=$(sh "$here/check-plugin.sh" "$tmp/r" 2>&1) && ok "copy with package.json passes" || no "copy with package.json ($out)"
sedi 's/"license": "MIT"/"license": "ISC"/' "$tmp/r/mcp-server/package.json"; expect_fail "license differs from package.json" 'license'
fresh; mkdir -p "$tmp/r/mcp-server"; cp "$repo/mcp-server/package.json" "$tmp/r/mcp-server/"
sedi 's#thierrypdamiba/save-point.git#other/other.git#' "$tmp/r/mcp-server/package.json"; expect_fail "repository differs from package.json" 'repository'
sh "$here/check-plugin.sh" a b >/dev/null 2>&1 && no "extra argument must fail" || ok "extra argument fails"

echo "check-plugin tests: $runs run, $((runs - fail)) passed, $fail failed"
[ "$fail" = 0 ]
