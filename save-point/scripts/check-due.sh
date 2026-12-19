#!/bin/sh
# Delivery-boundary check, suitable as a host prompt hook (e.g. Claude Code
# UserPromptSubmit). Reads only frontmatter, honors the delivery caps, and
# emits hook JSON with a one-line nudge when recall is due — otherwise nothing.
# The skill itself still owns actual delivery, suppression, and counter updates.
# State root: $SAVE_POINT_HOME if set, else ~/.save-point.
set -eu

# A hook must fail open: exit status 2 would block the person's prompt. With no
# SAVE_POINT_HOME and no HOME there is nothing to read, so stay quiet.
root=${SAVE_POINT_HOME:-"${HOME:-}/.save-point"}
[ -n "${SAVE_POINT_HOME:-}${HOME:-}" ] || exit 0
[ -d "$root" ] || exit 0

here=$(cd "$(dirname "$0")" && pwd)
now=$(date +%s)
today=$(date +%Y-%m-%d)
# The same moment as digits (YYYYMMDDHHMMSS), for a cheap text check of each queue below.
now_digits=$(date -u +%Y%m%d%H%M%S)
tab=$(printf '\t')

# frontmatter <file> <key> -> value (CRLF and byte-order-mark tolerant, trailing space trimmed; empty if missing)
# A byte-order mark (Windows Notepad adds one) hid the opening fence, so every setting read as
# missing and a `manual_only` opt-out was ignored.
frontmatter() {
  # A file the hook cannot read counts as missing. Under set -e a failed awk would exit 2 and block the prompt.
  [ -f "$1" ] && [ -r "$1" ] || { echo ""; return; }
  awk -v key="$2" '
    FNR == 1 { sub(/^\357\273\277/, "") }
    { sub(/\r$/, "") }
    # A fence with trailing spaces or tabs (an editor adds them) is still a fence. Left unread, every
    # setting read as missing and a `manual_only` opt-out was ignored.
    /^---[ \t]*$/ { fence++; next }
    # YAML allows spaces before the colon (`daily_limit : 0`). Left unread, that opt-out was ignored.
    fence == 1 && substr($0, 1, length(key)) == key && substr($0, length(key) + 1) ~ /^[ \t]*:/ {
      sub(/^[^:]*:[ \t]*/, ""); sub(/[ \t]+$/, ""); print; exit
    }
    fence >= 2 { exit }
  ' "$1" 2>/dev/null || :
}

# setting <file> <key> -> frontmatter value as YAML would read it for a person's hand edit:
# one pair of surrounding quotes and a trailing " # comment" are dropped. Without this,
# `interruption_style: "manual_only"` or `daily_limit: 0 # none` would be ignored and the hook would still nudge.
setting() {
  # The tab is a real byte: BSD sed (macOS) reads \t inside [...] as a backslash or the letter t,
  # which would cut the last letter t from a value such as a repository name.
  tab=$(printf '\t')
  frontmatter "$1" "$2" | sed -e "s/[ $tab][ $tab]*#.*\$//" -e "s/[ $tab]*\$//" \
    -e 's/^"\(.*\)"$/\1/' -e "s/^'\(.*\)'\$/\1/"
}

# Drop bytes that are not valid UTF-8 from a name, so the hook JSON is always valid UTF-8.
# Without iconv, keep printable ASCII only.
utf8_clean() {
  if command -v iconv >/dev/null 2>&1; then iconv -c -f UTF-8 -t UTF-8 2>/dev/null || true
  else LC_ALL=C tr -cd '\040-\176'; fi
}

iso_to_epoch() {
  # Only the form the skill writes (YYYY-MM-DDTHH:MM:SSZ). GNU date also reads words such as
  # `tomorrow` and loose numbers, and the result would differ between date flavours.
  case "$1" in
    [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z) ;;
    *) echo 0; return ;;
  esac
  date -u -j -f %Y-%m-%dT%H:%M:%SZ "$1" +%s 2>/dev/null || date -u -d "$1" +%s 2>/dev/null || echo 0
}

# Non-numbers and numbers over 9 digits (which could overflow shell arithmetic) give the default.
# Leading zeros are dropped: shell arithmetic reads 08 as a bad octal number and the hook would exit 2.
digits_or() {
  case "$1" in ''|*[!0-9]*) echo "$2"; return ;; esac
  n=$1
  while [ "${#n}" -gt 1 ] && [ "${n#0}" != "$n" ]; do n=${n#0}; done
  [ "${#n}" -gt 9 ] && echo "$2" || echo "$n"
}

# Profile: manual-only means never nudge.
style=$(setting "$root/profile.md" interruption_style)
# A value that is not natural_boundaries (for example `manual-only`, a near miss) is read as
# an opt-out: the person meant to turn nudges down, and a typo must not turn them up.
case "$style" in ''|natural_boundaries) ;; *) exit 0 ;; esac
limit=$(digits_or "$(setting "$root/profile.md" daily_limit)" 3)
# A daily limit of 0 means no unsolicited prompts, on any day.
[ "$limit" -gt 0 ] || exit 0
qpi=$(digits_or "$(setting "$root/profile.md" questions_per_interruption)" 1)
# Zero questions per interruption means no unsolicited prompts, like a daily limit of 0.
[ "$qpi" -gt 0 ] || exit 0
# The unit is read in any case and spaces are dropped: `3H` is 3 hours and `90 m` is 90 minutes.
# Reading `3H` as the 90m default would shorten a gap the person made longer.
gap=$(setting "$root/profile.md" minimum_gap | tr '[:upper:]' '[:lower:]' | tr -d ' \t')
case "$gap" in
  *m) gap_s=$(( $(digits_or "${gap%m}" 90) * 60 )) ;;
  *h) gap_s=$(( $(digits_or "${gap%h}" 2) * 3600 )) ;;
  *) gap_s=5400 ;;   # unparseable values fall back to the 90m default
esac

# Scheduler: flow mode, daily cap, minimum gap.
flow=$(iso_to_epoch "$(setting "$root/scheduler.md" flow_until)")
[ "$flow" -gt "$now" ] && exit 0
if [ "$(setting "$root/scheduler.md" prompt_date)" = "$today" ]; then
  raw=$(setting "$root/scheduler.md" prompts_today)
  count=$(digits_or "$raw" 0)
  # An all-digit count over 9 digits is over any cap: stay quiet, do not fall back to 0.
  case "$raw" in ''|*[!0-9]*) ;; *) [ "${#raw}" -gt 9 ] && count=$limit ;; esac
  [ "$count" -ge "$limit" ] && exit 0
fi
last=$(iso_to_epoch "$(setting "$root/scheduler.md" last_prompt_at)")
# A last prompt in the future (a clock that was wrong once) must not mute the hook until that date.
[ "$last" -le "$now" ] || last=0
[ $((now - last)) -lt "$gap_s" ] && exit 0

# With cross_repo_recall off, only the current repository's queue may nudge here.
# Only an empty value or `on` (any case) lets other repositories nudge. Any other value, such as
# `false` or `no`, is read as `off`: the person meant to isolate repositories, and a typo must not
# put one client's repository name into another client's session.
only_repo=""
cross=$(setting "$root/profile.md" cross_repo_recall | tr '[:upper:]' '[:lower:]')
if [ -n "$cross" ] && [ "$cross" != "on" ]; then
  only_repo=$(sh "$here/derive-repo-id.sh" . 2>/dev/null | tail -1) || true
  [ -n "$only_repo" ] || exit 0
fi

# Recall queues: collect repositories whose next_due_at has passed.
due_names=""; due_count=0
for f in "$root"/repositories/*/recall.md; do
  [ -f "$f" ] || continue
  if [ -n "$only_repo" ]; then
    case "$f" in */"$only_repo"/recall.md) ;; *) continue ;; esac
  fi
  # This loop runs on every prompt, so a repository that is not due costs one awk and nothing else.
  # Clean the value as `setting` does, then compare it as digits with the current UTC time.
  # Only a value that looks due goes on to iso_to_epoch, which still decides (it rejects a bad date).
  raw=$(frontmatter "$f" next_due_at)
  raw=${raw%%[ "$tab"]#*}
  raw=${raw%"${raw##*[! "$tab"]}"}
  case "$raw" in \"*\") raw=${raw#\"}; raw=${raw%\"} ;; \'*\') raw=${raw#\'}; raw=${raw%\'} ;; esac
  case "$raw" in
    [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z) ;;
    *) continue ;;
  esac
  # A leading 1 keeps shell arithmetic from reading a year such as 0000 as octal.
  d=${raw%Z}; y=${d%%-*}; d=${d#*-}; mo=${d%%-*}; d=${d#*-}; dy=${d%%T*}; d=${d#*T}
  hh=${d%%:*}; d=${d#*:}; mi=${d%%:*}; ss=${d#*:}
  digits="1$y$mo$dy$hh$mi$ss"
  [ "$digits" -le "1$now_digits" ] || continue
  next=$(iso_to_epoch "$raw")
  [ "$next" -gt 0 ] && [ "$next" -le "$now" ] || continue
  # Name at most 5 repositories. Every prompt carries this line, so a long list costs tokens each time.
  # Past 5 the name is never shown, so skip the pipeline that cleans it.
  if [ "$due_count" -lt 5 ]; then
    name=$(setting "$f" repository_name | tr -d '\000-\037\177' | utf8_clean | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g')
    due_names="$due_names${due_names:+, }${name:-unknown}"
  fi
  due_count=$((due_count + 1))
done
[ "$due_count" -gt 0 ] || exit 0
[ "$due_count" -le 5 ] || due_names="$due_names, and $((due_count - 5)) more"

printf '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"Save Point: recall is due for %s (%s). At the next natural boundary, offer at most %s question(s) per the save-point skill; it applies suppression rules and updates scheduler.md."}}\n' \
  "$due_count repository/ies" "$due_names" "$qpi"
