#!/bin/sh
# Fails when DEV-DIGEST.md is too long for the owner to read in two minutes.
# AGENTS.md says it stays under 60 lines, so 59 is the most it may hold.
# Usage: sh scripts/check-digest.sh [digest-file] [max-lines]
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
file=${1:-$root/DEV-DIGEST.md}
max=${2:-59}
[ -f "$file" ] || { echo "check-digest.sh: not a file: $file" >&2; exit 1; }
case "$max" in ''|*[!0-9]*) echo "check-digest.sh: max-lines must be a number" >&2; exit 1 ;; esac
lines=$(wc -l < "$file" | tr -d ' ')
echo "DEV-DIGEST.md $lines lines, most allowed $max"
[ "$lines" -le "$max" ] || { echo "TOO LONG: $lines lines is over the $max line limit in AGENTS.md" >&2; exit 1; }
