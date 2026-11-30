#!/bin/sh
# Canonical digest of a recorded answer, for recall.md answer_sha256.
# Usage: hash-answer.sh [file]   (reads stdin if no file)
# Canonical form: CRLF normalized to LF, leading ">" blockquote markers
# (with or without one following space) stripped per line, and all trailing
# newlines removed. Keep in exact agreement with SKILL.md.
# An answer with no text left after that (empty input, only newlines or
# markers) is refused: exit 1, no digest. Otherwise a failed read upstream
# would store the well-known empty-text digest as if it were an answer.
set -eu

[ $# -le 1 ] || { echo "usage: hash-answer.sh [file]" >&2; exit 1; }

sha256() { if command -v shasum >/dev/null 2>&1; then shasum -a 256; else sha256sum; fi; }
# BSD sed (macOS) does not read \r in a pattern, so the carriage return is a real byte here.
cr=$(printf '\r')
canon() { sed -e "s/$cr\$//" -e 's/^> \{0,1\}//' -e 's/^>$//'; }

if [ $# -ge 1 ] && [ "$1" != "-" ]; then
  [ -f "$1" ] || { echo "hash-answer.sh: not a file: $1" >&2; exit 1; }
  [ -r "$1" ] || { echo "hash-answer.sh: cannot read: $1" >&2; exit 1; }
  text=$(canon < "$1")
else
  text=$(canon)
fi
[ -n "$text" ] || { echo "hash-answer.sh: no answer text to hash" >&2; exit 1; }
printf '%s' "$text" | sha256 | cut -d' ' -f1
