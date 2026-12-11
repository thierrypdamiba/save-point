#!/bin/sh
# Checks save-point/agents/openai.yaml, the Codex agent manifest. Codex reads it
# to show the skill name and a starter prompt. Nothing else in CI looked at it.
# Fails when:
# - the file is missing, has a tab in its indent, or has no `interface:` block
# - display_name, short_description or default_prompt is missing or empty
# - default_prompt does not name the skill as $save-point
# - display_name is not "Save Point"
# Usage: sh scripts/check-agent-manifest.sh [repo-root]
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
f="$root/save-point/agents/openai.yaml"
[ -f "$f" ] || { echo "MISSING $f" >&2; exit 1; }
bad=0
fail() { echo "BAD $1" >&2; bad=1; }
grep -q "$(printf '\t')" "$f" && fail "tab character in openai.yaml (YAML needs spaces)"
grep -q '^interface:[[:space:]]*$' "$f" || fail "no top level 'interface:' block"
for k in display_name short_description default_prompt; do
  v=$(sed -n "s/^  $k:[[:space:]]*//p" "$f" | head -n 1 | sed 's/^"\(.*\)"[[:space:]]*$/\1/')
  [ -n "$v" ] || { fail "interface.$k is missing or empty"; continue; }
  case $k in
    display_name) [ "$v" = "Save Point" ] || fail "display_name is '$v', want 'Save Point'" ;;
    default_prompt) case $v in *'$save-point'*) ;; *) fail "default_prompt does not name \$save-point" ;; esac ;;
  esac
done
[ "$bad" = 0 ] || exit 1
echo "agent manifest ok"
