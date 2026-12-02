#!/bin/sh
# Checks hash-answer.sh against fixed digests. The canonical form must not drift,
# because a stored answer_sha256 is compared against a fresh digest later.
# Run from anywhere: sh scripts/test-hash-answer.sh. CI calls this file.
set -e
cd "$(dirname "$0")/.."
H=save-point/scripts/hash-answer.sh
pass=0
# check <name> <expected sha256> <input printf format>
check() {
  got=$(printf "$3" | sh "$H")
  [ "$got" = "$2" ] || { echo "FAIL $1: got $got want $2"; exit 1; }
  pass=$((pass + 1))
}
ABC=ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
A_B=$(printf 'a\n\nb' | sha256sum | cut -d' ' -f1)
check "plain" "$ABC" 'abc'
check "trailing newlines removed" "$ABC" 'abc\n\n\n'
check "quote marker with space" "$ABC" '> abc\n'
check "quote marker without space" "$ABC" '>abc\n'
check "CRLF" "$ABC" '> abc\r\n'
check "blockquote with blank quoted line" "$A_B" '> a\n>\n> b\n\n'
check "CRLF blockquote" "$A_B" '> a\r\n>\r\n> b\r\n'
# Only one space after the marker is part of the marker.
check "second space kept" "$(printf ' abc' | sha256sum | cut -d' ' -f1)" '>  abc\n'
# A change of one word changes the digest.
[ "$(printf 'abd' | sh "$H")" != "$ABC" ] || { echo "FAIL digest ignores a change"; exit 1; }
pass=$((pass + 1))
# File argument and stdin agree.
d=$(mktemp -d)
printf '> abc\n' > "$d/ans.md"
[ "$(sh "$H" "$d/ans.md")" = "$ABC" ] || { echo "FAIL file argument"; exit 1; }
[ "$(sh "$H" - < "$d/ans.md")" = "$ABC" ] || { echo "FAIL dash argument"; exit 1; }
pass=$((pass + 2))
# A missing file is an error with no digest on stdout.
if out=$(sh "$H" "$d/none" 2>/dev/null); then echo "FAIL missing file exited 0"; exit 1; fi
[ -z "$out" ] || { echo "FAIL missing file printed stdout"; exit 1; }
pass=$((pass + 1))
# A missing file and a directory give one plain line and exit 1, as the other scripts do.
for bad in "$d/none" "$d"; do
  out=$(sh "$H" "$bad" 2>"$d/err") && { echo "FAIL $bad exited 0"; exit 1; }
  rc=$?
  [ "$rc" -eq 1 ] || { echo "FAIL $bad exit $rc, want 1"; exit 1; }
  [ -z "$out" ] || { echo "FAIL $bad printed stdout"; exit 1; }
  [ "$(wc -l < "$d/err" | tr -d ' ')" -eq 1 ] || { echo "FAIL $bad stderr not one line"; exit 1; }
  grep -q "^hash-answer.sh: not a file: $bad\$" "$d/err" || { echo "FAIL $bad message"; exit 1; }
  pass=$((pass + 3))
done
# Extra arguments are refused: one usage line, exit 1, no digest.
printf 'abc' > "$d/a"
out=$(sh "$H" "$d/a" "$d/a" 2>"$d/err") && { echo "FAIL two args exited 0"; exit 1; }
[ -z "$out" ] || { echo "FAIL two args printed stdout"; exit 1; }
[ "$(wc -l < "$d/err" | tr -d ' ')" -eq 1 ] || { echo "FAIL two args stderr not one line"; exit 1; }
grep -q '^usage: hash-answer.sh' "$d/err" || { echo "FAIL two args message"; exit 1; }
pass=$((pass + 3))
# An answer with no text is refused, not hashed as the empty string.
for empty in '' '\n\n' '>\n' '> \r\n'; do
  if out=$(printf "$empty" | sh "$H" 2>"$d/err"); then echo "FAIL empty answer exited 0"; exit 1; fi
  [ -z "$out" ] || { echo "FAIL empty answer printed a digest"; exit 1; }
  [ "$(wc -l < "$d/err" | tr -d ' ')" -eq 1 ] || { echo "FAIL empty answer stderr not one line"; exit 1; }
  grep -q 'no answer text' "$d/err" || { echo "FAIL empty answer message"; exit 1; }
  pass=$((pass + 1))
done
# An answer with a NUL byte is refused. The shell would drop the byte and the digest would not match the input.
printf 'a\000b' > "$d/nul"
for mode in stdin file; do
  if [ "$mode" = stdin ]; then out=$(sh "$H" < "$d/nul" 2>"$d/err"); else out=$(sh "$H" "$d/nul" 2>"$d/err"); fi && { echo "FAIL NUL $mode exited 0"; exit 1; }
  [ -z "$out" ] || { echo "FAIL NUL $mode printed a digest"; exit 1; }
  grep -q 'NUL byte' "$d/err" || { echo "FAIL NUL $mode message"; exit 1; }
  pass=$((pass + 1))
done
echo "hash-answer: $pass checks passed"
