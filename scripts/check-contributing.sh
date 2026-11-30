#!/bin/sh
# Fails when CONTRIBUTING.md does not name AGENTS.md, does not name the dev branch,
# or omits any scripts/test-*.sh file, or when the public-issue notice is missing from
# CONTRIBUTING.md or from an issue template. A contributor who follows a stale file
# opens a pull request against the wrong branch or skips a check.
# Usage: sh scripts/check-contributing.sh [repo-root]   (default: the repository this script is in)
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
f="$root/CONTRIBUTING.md"
[ -f "$f" ] || { echo "no CONTRIBUTING.md under $root" >&2; exit 1; }
bad=0
grep -q 'AGENTS\.md' "$f" || { echo "MISSING AGENTS.md"; bad=1; }
grep -Eq '`dev`' "$f" || { echo "MISSING dev branch rule (name \`dev\` in backticks)"; bad=1; }
notice='Issues here are public'
grep -qF "$notice" "$f" || { echo "MISSING public-issue notice in CONTRIBUTING.md"; bad=1; }
tpls=0
for t in "$root"/.github/ISSUE_TEMPLATE/*.md; do
  [ -f "$t" ] || continue
  tpls=$((tpls + 1))
  grep -qF "$notice" "$t" || { echo "MISSING public-issue notice in $(basename "$t")"; bad=1; }
done
[ "$tpls" -gt 0 ] || { echo "MISSING issue templates under $root/.github/ISSUE_TEMPLATE"; bad=1; }
n=0
for t in "$root"/scripts/test-*.sh; do
  [ -f "$t" ] || continue
  n=$((n + 1))
  b=$(basename "$t")
  grep -qF "$b" "$f" || { echo "MISSING test script $b"; bad=1; }
done
[ "$n" -gt 0 ] || { echo "no test scripts found under $root/scripts" >&2; exit 1; }
[ "$bad" = 0 ] || exit 1
echo "CONTRIBUTING.md ok ($n test scripts named)"
