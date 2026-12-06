#!/bin/sh
# Checks hash-source.sh: fixed digests, the snapshot copy, its permissions, and
# the error paths. A stored source_sha256 is compared against a fresh digest
# later, and a snapshot must hold the exact bytes the answer was right for.
# Run from anywhere: sh scripts/test-hash-source.sh. CI calls this file.
set -e
cd "$(dirname "$0")/.."
H=$(pwd)/save-point/scripts/hash-source.sh
pass=0
fail() { echo "FAIL $1"; exit 1; }
ok() { pass=$((pass + 1)); }

d=$(mktemp -d)
cd "$d"
printf 'hello\n' > a
printf 'hello\n' > b
printf 'x\r\ny' > c
HELLO=5891b5b522d5df086d0ff0b110fbd9d21bb4fc7163af34d08286a2e846f6be03
CRLF=$(printf 'x\r\ny' | sha256sum | cut -d' ' -f1)

# Digest of raw bytes, one line per file, in the order given, path as given.
out=$(sh "$H" a b c)
[ "$out" = "$HELLO  a
$HELLO  b
$CRLF  c" ] || fail "digest lines: $out"
ok
# Raw bytes: the CRLF file is not normalized (unlike an answer digest).
[ "$CRLF" != "$(printf 'x\ny' | sha256sum | cut -d' ' -f1)" ] || fail "test input does not distinguish CRLF"
ok

# Snapshot: one copy per distinct digest, named by digest, exact bytes, private.
out=$(sh "$H" --snapshot snap a b c)
[ "$(ls -A snap | wc -l | tr -d ' ')" = "2" ] || fail "snapshot count"
ok
cmp -s a "snap/$HELLO" || fail "snapshot bytes a"
cmp -s c "snap/$CRLF" || fail "snapshot bytes c"
ok
[ "$(stat -c %a snap 2>/dev/null || stat -f %Lp snap)" = "700" ] || fail "snapshot dir mode"
[ "$(stat -c %a "snap/$HELLO" 2>/dev/null || stat -f %Lp "snap/$HELLO")" = "600" ] || fail "snapshot file mode"
ok
[ "$out" = "$(sh "$H" a b c)" ] || fail "snapshot run prints the same lines"
ok

# A later edit does not touch the stored copy, and the edit gets its own copy.
printf 'hello world\n' > a
sh "$H" --snapshot snap a >/dev/null
[ "$(cat "snap/$HELLO")" = "hello" ] || fail "old snapshot changed"
[ "$(ls -A snap | wc -l | tr -d ' ')" = "3" ] || fail "edited copy not stored"
ok
# No temp file is left behind.
for f in snap/.[!.]*; do [ ! -e "$f" ] || fail "temp file left in snapshot dir: $f"; done
ok

# Errors: exit 1, no digest on stdout, no snapshot directory for a bad file list.
if o=$(sh "$H" a nope 2>/dev/null); then fail "missing file exited 0"; fi
[ -z "$o" ] || fail "missing file printed stdout"
if o=$(sh "$H" --snapshot never a nope 2>/dev/null); then fail "missing file with snapshot exited 0"; fi
[ ! -e never ] || fail "snapshot dir created before files were checked"
mkdir dir
if sh "$H" dir >/dev/null 2>&1; then fail "directory exited 0"; fi
ok
# An unreadable file fails before any output or copy. Root can read anything,
# so as root the case runs as user 65534 through setpriv, or is skipped.
mkdir ur && chmod 755 ur && cp a ur/ok && printf 'secret\n' > ur/locked && chmod 000 ur/locked
chmod 755 "$d"
runas=""
if [ "$(id -u)" != "0" ]; then runas="env"
elif command -v setpriv >/dev/null 2>&1 && setpriv --reuid=65534 --regid=65534 --clear-groups true 2>/dev/null; then
  runas="setpriv --reuid=65534 --regid=65534 --clear-groups"
  chmod 777 ur
fi
if [ -n "$runas" ] && ! $runas sh -c 'cat ur/locked' >/dev/null 2>&1; then
  if o=$($runas sh "$H" --snapshot ur/snap ur/ok ur/locked 2>ur.err); then fail "unreadable file exited 0"; fi
  [ -z "$o" ] || fail "unreadable file printed stdout: $o"
  [ ! -e ur/snap ] || fail "snapshot dir created for unreadable file"
  [ "$(wc -l < ur.err | tr -d ' ')" = "1" ] || fail "unreadable file stderr lines"
  case $(cat ur.err) in "error: cannot read: ur/locked") ;; *) fail "unreadable file message: $(cat ur.err)" ;; esac
  ok
else
  echo "note: unreadable-file case skipped (cannot drop root privileges)"
fi
# An existing snapshot folder keeps its mode (only a folder this run creates is set to 0700).
mkdir keep && chmod 755 keep
sh "$H" --snapshot keep a >/dev/null
[ "$(stat -c %a keep 2>/dev/null || stat -f %Lp keep)" = "755" ] || fail "existing snapshot dir mode changed"
[ -f "keep/$(sh "$H" a | cut -d' ' -f1)" ] || fail "snapshot not written into existing dir"
ok
for args in "" "--snapshot" "--snapshot snap"; do
  # shellcheck disable=SC2086
  if o=$(sh "$H" $args 2>&1); then fail "usage case '$args' exited 0"; fi
  case "$o" in usage:*) ;; *) fail "usage case '$args' message: $o" ;; esac
done
ok
# "--" ends the options: a file named like an option can be given after it.
printf 'hello\n' > ./-f.md
[ "$(sh "$H" -- ./-f.md)" = "$HELLO  ./-f.md" ] || fail "-- digest line"
[ "$(sh "$H" -- -f.md)" = "$HELLO  -f.md" ] || fail "-- dash file digest"
sh "$H" --snapshot dsnap -- -f.md >/dev/null
[ -f "dsnap/$HELLO" ] || fail "-- with --snapshot wrote no copy"
if o=$(sh "$H" -- 2>&1); then fail "-- alone exited 0"; fi
case "$o" in usage:*) ;; *) fail "-- alone message: $o" ;; esac
# A snapshot path that is a file gets one plain error and writes nothing.
printf 'x' > notdir
if o=$(sh "$H" --snapshot notdir a 2>&1); then fail "snapshot path that is a file exited 0"; fi
[ -z "$(sh "$H" --snapshot notdir a 2>/dev/null)" ] || fail "digest printed for bad snapshot path"
case "$o" in "error: snapshot path is not a folder: notdir") ;; *) fail "snapshot-is-file message: $o" ;; esac
[ "$(cat notdir)" = "x" ] || fail "file at snapshot path changed"
ok
echo "hash-source: $pass check groups passed"
