#!/bin/sh
# Canonical digest of a recorded answer, for recall.md answer_sha256.
# Usage: hash-answer.sh [--] [file]   (reads stdin if no file)
# Canonical form: CRLF normalized to LF, leading ">" blockquote markers
# (with or without one following space) stripped per line, and all trailing
# newlines removed. Keep in exact agreement with SKILL.md.
# An answer with no text left after that (empty input, only newlines or
# markers) is refused: exit 1, no digest. Otherwise a failed read upstream
# would store the well-known empty-text digest as if it were an answer.
set -eu

# One leading "--" ends options, as in the other scripts that take a path.
if [ $# -ge 1 ] && [ "$1" = "--" ]; then shift; fi
[ $# -le 1 ] || { echo "usage: hash-answer.sh [file]" >&2; exit 1; }

sha256() { if command -v shasum >/dev/null 2>&1; then shasum -a 256; else sha256sum; fi; }
# BSD sed (macOS) does not read \r in a pattern, so the carriage return is a real byte here.
cr=$(printf '\r')
canon() { sed -e "s/$cr\$//" -e 's/^> \{0,1\}//' -e 's/^>$//'; }

if [ $# -ge 1 ] && [ "$1" != "-" ]; then
  [ -f "$1" ] || { echo "hash-answer.sh: not a file: $1" >&2; exit 1; }
  [ -r "$1" ] || { echo "hash-answer.sh: cannot read: $1" >&2; exit 1; }
  src=$1
else
  tmp=$(mktemp "${TMPDIR:-/tmp}/hash-answer.XXXXXX")
  # The temp file holds the answer text. Remove it on a signal too, not only on a normal exit.
  trap 'rm -f "$tmp"' EXIT
  trap 'exit 129' HUP
  trap 'exit 130' INT
  trap 'exit 143' TERM
  cat > "$tmp"
  src=$tmp
fi
# The shell drops NUL bytes when it holds text, so the digest would not match
# the bytes given. An answer is text. Refuse one that holds a NUL.
total=$(wc -c < "$src")
kept=$(tr -d '\000' < "$src" | wc -c)
[ "$total" -eq "$kept" ] || { echo "hash-answer.sh: answer holds a NUL byte" >&2; exit 1; }
text=$(canon < "$src")
[ -n "$text" ] || { echo "hash-answer.sh: no answer text to hash" >&2; exit 1; }
printf '%s' "$text" | sha256 | cut -d' ' -f1
