#!/bin/sh
# Fails when a workflow in .github/workflows has no top-level `permissions:` block,
# or grants any write scope. Without the block, the job token gets the repository
# default, which can include write access. CI here only reads the checkout.
# Also fails when a job has no `timeout-minutes:`. Without it a hung job runs for the
# GitHub default of 6 hours.
# Usage: sh scripts/check-workflow-permissions.sh [repo-root]   (default: the repository this script is in)
set -eu
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
dir="$root/.github/workflows"
n=0; bad=0
for f in "$dir"/*.yml "$dir"/*.yaml; do
  [ -f "$f" ] || continue
  n=$((n + 1))
  name=${f#"$root"/}
  # A top-level key starts in column 1. Inside it, the scopes are indented lines.
  block=$(awk '/^permissions:/ { on = 1; print; next } on && /^[^ #]/ { exit } on { print }' "$f")
  if [ -z "$block" ]; then
    echo "NO PERMISSIONS BLOCK $name (add: permissions: contents: read)"; bad=1; continue
  fi
  if printf '%s\n' "$block" | grep -Eq ':[[:space:]]*write([[:space:]]|$)|write-all'; then
    echo "WRITE PERMISSION $name"; bad=1
  fi
  # Each job is a 2-space-indented key under `jobs:`. It needs a 4-space `timeout-minutes:`.
  missing=$(awk '
    /^jobs:/ { inj = 1; next }
    inj && /^[^ #]/ { inj = 0 }
    inj && /^  [A-Za-z0-9_-]+:[[:space:]]*$/ { if (job != "" && !seen) print job; job = $1; seen = 0; next }
    inj && /^    timeout-minutes:[[:space:]]*[0-9]+/ { seen = 1 }
    END { if (job != "" && !seen) print job }
  ' "$f")
  if [ -n "$missing" ]; then
    for j in $missing; do echo "NO TIMEOUT $name job ${j%:} (add: timeout-minutes: 15)"; done
    bad=1
  fi
done
[ "$n" -gt 0 ] || { echo "no workflows found under $dir" >&2; exit 1; }
[ "$bad" = 0 ] || exit 1
echo "workflow permissions ok for $n file(s)"
