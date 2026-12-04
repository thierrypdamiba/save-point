#!/bin/sh
# Prints the size of save-point/SKILL.md and fails when it is over the ceiling.
# The agent reads this whole file into its context each time the skill runs, so
# growth costs every user on every session. The ceiling is a deliberate number:
# raising it is a decision to make in review, with docs/teams.md updated to match.
# Usage: sh scripts/check-skill-size.sh [skill-file] [ceiling-bytes]
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
file=${1:-$root/save-point/SKILL.md}
ceiling=${2:-45000}
[ -f "$file" ] || { echo "check-skill-size.sh: not a file: $file" >&2; exit 1; }
case "$ceiling" in ''|*[!0-9]*) echo "check-skill-size.sh: ceiling must be a number of bytes" >&2; exit 1 ;; esac
bytes=$(wc -c < "$file" | tr -d ' ')
# Rough figure: English text runs near 4 bytes per token. It is an estimate, not a measurement.
echo "SKILL.md $bytes bytes (about $((bytes / 4)) tokens), ceiling $ceiling"
[ "$bytes" -le "$ceiling" ] || { echo "TOO LARGE: $bytes bytes is over the $ceiling byte ceiling" >&2; exit 1; }
