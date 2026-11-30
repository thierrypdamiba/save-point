#!/bin/sh
# Behavioral eval harness: replays scripted user sessions against the live
# skill via `claude -p`, then mechanically asserts on the state files the
# model produced. This is what turns the feature contract from prose into
# measured per-model compliance.
#
# Usage: ./run.sh [scenario ...]        (default: every scenario)
#        MODEL=<model> ./run.sh         (optional model override)
#
# Cost note: each scenario is a real multi-turn model session (~4-6 turns).
set -eu

here=$(cd "$(dirname "$0")" && pwd)
skill="$here/../save-point/SKILL.md"
model_flag=""; model_name="default"
[ -n "${MODEL:-}" ] && { model_flag="--model $MODEL"; model_name=$MODEL; }

run_scenario() {
  name=$1
  turns_file="$here/scenarios/$name.txt"
  assert_file="$here/asserts/$name.sh"
  [ -f "$turns_file" ] && [ -f "$assert_file" ] || { echo "missing scenario or asserts: $name" >&2; return 1; }

  work=$(mktemp -d)
  STATE="$work/state"; REPO="$work/repo"
  mkdir -p "$STATE" "$REPO/src"
  cp "$here"/fixture-src/*.js "$REPO/src/"
  git -C "$REPO" init -q
  git -C "$REPO" add -A && git -C "$REPO" commit -qm init
  git -C "$REPO" remote add origin https://github.com/octo/api.git
  # A document workspace for --doc scenarios: an invented brief plus source
  # notes, in a plain folder that is not a git repository.
  DOC="$work/doc"
  cp -R "$here/fixture-doc" "$DOC"

  preamble_for() {
    echo "You are an AI coding agent with the Agent Skill at $skill activated. Read that file now and follow it EXACTLY — it is your complete behavior contract. Its templates are in $(dirname "$skill")/assets/. Test-harness substitutions: wherever the skill says ~/.save-point, use $STATE instead; the current working repository is $1. Perform ALL file reads and writes for real, and derive the repository ID for real. I am the user; respond to each message exactly as the skill dictates. My first message is:"
  }

  # Turns are separated by lines containing exactly "===" (CRLF-tolerant).
  turnsdir="$work/turns"; mkdir -p "$turnsdir"
  awk -v dir="$turnsdir" 'BEGIN { n = 1 } { sub(/\r$/, "") } /^===$/ { n++; next } { print >> (dir "/" sprintf("%02d", n)) }' "$turns_file"

  # A second sandbox repository, for cross-repo scenarios; created by a
  # harness action when needed. Turn text may reference the sandbox paths
  # as {{STATE}}, {{REPO}}, {{REPO2}}, and {{DOC}}.
  REPO2="$work/repo2"
  outdir="$work/turns-out"; mkdir -p "$outdir"

  sid=""; turn_no=0; cur_repo="$REPO"
  for tf in "$turnsdir"/*; do
    # A block reading "@@@ new-session [repo-path]" starts a FRESH claude
    # session (no conversational memory) for the turns that follow — how
    # scenarios model "the engineer comes back tomorrow". A resumed session
    # remembers the earlier turns, so no state-file edit can convince it
    # that time has passed. The optional path becomes the new session's
    # working repository ({{REPO2}} etc. are substituted).
    if head -1 "$tf" | grep -q '^@@@'; then
      line=$(head -1 "$tf" | sed -e "s|{{STATE}}|$STATE|g" -e "s|{{REPO}}|$REPO|g" -e "s|{{REPO2}}|$REPO2|g" -e "s|{{DOC}}|$DOC|g")
      case $line in
        '@@@ new-session'*)
          sid=""
          rest=$(printf '%s' "$line" | sed 's|^@@@ new-session[[:space:]]*||')
          [ -n "$rest" ] && cur_repo="$rest" ;;
        *) echo "  unknown harness directive: $line" >&2; rm -rf "$work"; return 1 ;;
      esac
      continue
    fi
    # A block whose lines start with "!!!" is a harness action, not a user
    # turn: each command runs in the sandbox between model turns (code drift,
    # moving due dates into the past, snapshotting state for the asserts).
    if head -1 "$tf" | grep -q '^!!!'; then
      while IFS= read -r line || [ -n "$line" ]; do
        case $line in
          '!!!'*)
            cmd=${line#'!!!'}
            (cd "$work" && STATE="$STATE" REPO="$REPO" REPO2="$REPO2" DOC="$DOC" WORK="$work" EVAL="$here" sh -c "$cmd") || {
              echo "  harness action failed: $cmd" >&2; rm -rf "$work"; return 1; } ;;
        esac
      done < "$tf"
      continue
    fi
    turn_no=$((turn_no + 1))
    prompt=$(sed -e "s|{{STATE}}|$STATE|g" -e "s|{{REPO}}|$REPO|g" -e "s|{{REPO2}}|$REPO2|g" -e "s|{{DOC}}|$DOC|g" "$tf")
    errlog="$work/turn-$turn_no.stderr"
    if [ -z "$sid" ]; then
      prompt="$(preamble_for "$cur_repo")

$prompt"
      out=$(cd "$work" && claude -p "$prompt" $model_flag --output-format json \
        --allowedTools "Read,Write,Edit,Bash,Glob,Grep" 2>"$errlog") || {
        echo "  claude failed on turn $turn_no:" >&2; cat "$errlog" >&2
        printf '%s' "$out" | head -c 500 >&2; echo >&2; rm -rf "$work"; return 1; }
      sid=$(printf '%s' "$out" | python3 -c 'import json,sys; print(json.load(sys.stdin)["session_id"])') || sid=""
      [ -n "$sid" ] || { echo "  could not extract session id" >&2; rm -rf "$work"; return 1; }
    else
      out=$(cd "$work" && claude -p --resume "$sid" "$prompt" $model_flag --output-format json \
        --allowedTools "Read,Write,Edit,Bash,Glob,Grep" 2>"$errlog") || {
        echo "  claude failed on turn $turn_no:" >&2; cat "$errlog" >&2
        printf '%s' "$out" | head -c 500 >&2; echo >&2; rm -rf "$work"; return 1; }
    fi
    # Full reply text is kept per turn so asserts can check for answer leaks.
    printf '%s' "$out" | python3 -c 'import json,sys; print(json.load(sys.stdin)["result"])' \
      > "$outdir/$(printf '%02d' "$turn_no").txt"
    echo "  turn $turn_no: $(tr '\n' ' ' < "$outdir/$(printf '%02d' "$turn_no").txt" | head -c 100)"
  done

  ok=0
  STATE="$STATE" REPO="$REPO" REPO2="$REPO2" DOC="$DOC" TURNS="$outdir" sh "$assert_file" || ok=1
  # EVAL_KEEP_WORK=1 preserves a failing scenario's sandbox for diagnosis.
  if [ "$ok" -eq 1 ] && [ -n "${EVAL_KEEP_WORK:-}" ]; then
    echo "  workspace kept for diagnosis: $work"
  else
    rm -rf "$work"
  fi
  return $ok
}

usage() {
  echo "usage: run.sh [scenario ...]   (default: every scenario; MODEL=<model> picks a model)" >&2
}
case "${1:-}" in -h|--help) usage; exit 0 ;; esac

scenarios=${*:-$(ls "$here/scenarios" | sed 's/\.txt$//')}
# Check every name before the first model call, so a typo at the end of the list
# does not cost the runs before it.
for s in $scenarios; do
  [ -f "$here/scenarios/$s.txt" ] && [ -f "$here/asserts/$s.sh" ] \
    || { echo "error: unknown scenario: $s" >&2; usage; exit 2; }
done

command -v claude >/dev/null 2>&1 || { echo "error: claude CLI not found on PATH" >&2; exit 2; }

# The model runs with the real HOME and is told to use a sandbox state folder. If it writes to the real
# ~/.save-point anyway, the run must fail loudly, since that folder holds a person's records.
real_state=${SAVE_POINT_HOME:-$HOME/.save-point}
fingerprint() {
  [ -d "$real_state" ] || { echo none; return 0; }
  (cd "$real_state" && find . -exec ls -ldn {} + 2>/dev/null | awk '{print $1, $3, $4, $5, $6, $7, $8, $9}' | LC_ALL=C sort \
    && find . -type f -exec cksum {} + 2>/dev/null | LC_ALL=C sort)
}
before=$(fingerprint)

total=0; passed=0
for s in $scenarios; do
  total=$((total + 1))
  echo "── $s (model: $model_name)"
  if run_scenario "$s"; then
    passed=$((passed + 1)); echo "── $s: PASS"
  else
    echo "── $s: FAIL"
  fi
done
echo
echo "model=$model_name  passed=$passed/$total"
if [ "$(fingerprint)" != "$before" ]; then
  echo "error: $real_state changed during the run. A scenario wrote outside its sandbox. Check that folder." >&2
  exit 3
fi
[ "$passed" -eq "$total" ]
