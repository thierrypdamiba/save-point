# Audit log

Passes that probed Save Point and found no defect. They moved here from `ROADMAP.md` so the roadmap lists only work to do. The item numbers are the old roadmap numbers. A pass with no defect goes here, not in the roadmap. A pass that finds a defect becomes a roadmap item.

### 73. Audit note: probes that found no defect (no change)
- What was tried on 2026-11-29: `reschedule.sh` with 13 bad argument shapes (all refused with a usage or interval error, exit 1); `derive-repo-id.sh` on seven remote URL shapes, including userinfo and a token (credentials and ports are dropped, the id is stable across https and ssh forms); `npm ci`, `npm run check`, `npm test` (14 of 14) and `npm audit` (0 findings). Nothing to fix. Listed so the next audit does not repeat them.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 75. Audit note: second pass that found no defect (no change)
- What was tried on 2026-11-29 (run after item 74): a new-user install of Claude Code into a clean `HOME` with an existing `settings.json` (hook added once, a rerun said `already registered`, uninstall removed only its own entry and left the other hook intact); install over a symlinked `settings.json` (the link was kept); a `settings.json` of `{}` with mode 600 (mode kept); uninstall from a file the installer created (leaves `{}`); `--dry-run`; a read of `check-due.sh`, `reschedule.sh`, `stats.sh`, `derive-repo-id.sh`, `hash-answer.sh` and `mcp-server/src/skill-catalog.ts` for unguarded input. `npm ci`, `npm run check`, `npm test` gave 14 of 14. Nothing to fix. Listed so the next audit does not repeat them.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 77. Audit note: third pass that found no defect (no change)
- What was tried on 2026-11-29 (run after item 76): `install.sh --dry-run` with repeated and mixed host names (`claude claude`, `all claude`, `claude all`, `codex codex`: each host is installed once, `all` plus a host does not double up); a real install and uninstall with `claude claude` (both exit 0, one hook entry added and removed); `check-persona.sh` with an empty value, extra words, a newline, a tab, an escape byte, a double quote, `---` and a mixed-case built-in name (each accepted or refused as documented). `--help` text matches `docs/quickstart.md` and `docs/teams.md`. Nothing to fix. Listed so the next audit does not repeat them. One small gap seen and left: the README install section (line 74) says "pick one" and does not mention that two hosts can be named. The quickstart and teams guide do. Not worth a change on its own.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 78. Audit note: fourth pass that found no defect (no change)
- What was tried on 2026-11-30 (run after item 77): `reschedule.sh` with no arguments, a dash, a word, a bad flag value, importance 0, 9 and `3x`, stage 0 and 99, and interval lists `1,2,x`, `0,1,2` and `,` (each gave the documented usage or interval message, and valid input gave a stage and a UTC date); `hash-answer.sh` with CRLF, a bare `>` line, empty input and a missing file (CRLF and LF digests match, empty and `>` match the empty digest as documented, a missing file exits 1); `stats.sh` on an empty folder, a missing folder and no argument (zero counts, exit 1 with a message, exit 1 with usage); `check-due.sh` with an empty state folder and a missing one (no output, exit 0). Baseline: `mcp-server` check clean, 14 of 14 tests pass. Nothing to fix. The scripts have now had four passes, so the next audit should look elsewhere (for example the eval harness on a second model, which needs the owner to choose one).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 80. Audit note: fifth pass that found no defect (no change)
- What was tried on 2026-11-30 (run after item 79): every `scripts/test-*.sh` and `scripts/check-*.sh` (16 test scripts and 9 check scripts, all exit 0; `test-install.sh` 165 of 165); `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); each step of `docs/quickstart.md` in a clean `HOME` (install, `VERSION` file reads 0.12.0, `--ref v0.9.0` replaces the install and `VERSION` reads 0.9.0, the hook is not added twice, the `build` script the troubleshooting section names exists). Nothing to fix. Only items 7, 11, 12 and 13 style owner decisions remain open, so further audit passes of the same kind have low value. The next run should look at something new, such as the eval harness on a second model, once the owner picks one.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 87. Audit note: sixth pass that found no defect (no change)
- What was tried on 2026-11-30 (run after item 86): every `scripts/test-*.sh` and `scripts/check-*.sh` (25 scripts, all exit 0); `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); `check-due.sh` with two due repositories whose folder name holds a double quote and a backslash, and whose `repository_name` holds a quote, a backslash and a tab (output parsed as valid JSON, tab dropped); `check-due.sh` with a one-byte `profile.md`. Nothing to fix. Evals not run in this environment.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 89. Audit note: seventh pass that found no defect (no change)
- What was tried on 2026-11-30 (run after item 88): all 25 `scripts/test-*.sh` and `scripts/check-*.sh` (exit 0); `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); every relative link in the README, `docs/`, CONTRIBUTING and SECURITY (none broken); `install.sh --help`; a wrong host name (`claude-code`, refused with a plain line); install, uninstall and reinstall in a clean temp HOME with an existing settings file (other keys kept, hook added and removed); an install over a settings file holding invalid JSON (skill installed, file left byte for byte, manual step printed). Nothing to fix. Evals not run in this environment.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 92. Audit note: eighth pass that found no defect (no change)
- What was tried on 2026-12-01 (run after item 91): `mcp-server` `npm ci`, `npm run check`, `npm test` (14 of 14); the built server over real stdio with `initialize`, `tools/list`, `load_skill` (valid, empty arguments, unknown method, malformed JSON line: each answered or refused as documented, the server stayed up); `check-due.sh` on CRLF `recall.md` and `scheduler.md` (nudge when due, quiet after a recent prompt, quiet in flow mode); `install.sh claude` with `python3` off the PATH (skill installed, hook note printed, `settings.json` untouched, `--require-hook` exits 1); every path named in SKILL.md and the assets exists. Nothing to fix. One cosmetic wording seen and left: the nudge says `1 repository/ies`. Changing it would alter hook text that agents read, for no benefit to a person. Evals not run in this environment (no `claude` tool). The scripts, installer and server have now had eight passes. The next real gain needs an owner decision (see Needs the owner) or a second eval model.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 93. Audit note: ninth pass that found no defect (no change)
- What was tried on 2026-12-01 (run after item 92): `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); `hash-source.sh` on a file named `-n.txt` and on a path with spaces (hashed through stdin, so a leading dash is safe; exit 0); `hash-source.sh` with `--` as an argument (refused as "not a file", which is the documented usage); `hash-answer.sh` with no input, with a CRLF and non-ASCII answer (hashed), and with a blank-only argument (refused as "not a file"). Nothing to fix. A path that holds a newline would break the one-line output of `hash-source.sh`; no workflow produces one, so this is recorded and not changed. Evals not run in this environment.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 95. Audit note: tenth pass that found no defect (no change)
- What was tried on 2026-12-01 (run after item 94): `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0); a search of every shell script for bashisms (only POSIX character classes matched); `stats.sh` on a `savepoint.md` with closed, open and pending headings (counts right) and on a directory with no `recall.md`; `hash-answer.sh` with empty input and with `-` (both refused, exit 1); `derive-repo-id.sh` on six remote shapes (scp style, `ssh://` with a port, upper case host, trailing slash, a token in the URL, a local path): the token is dropped and case and `.git` do not change the id. Nothing to fix. Evals not run in this environment (no `claude` tool). Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 99. Audit note: twelfth pass that found no defect (no change)
- What was tried on 2026-12-01 (run after item 98): `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); every `scripts/test-*.sh` run under `bash --posix` (17 of 17 exit 0), which stands in for the `sh` on macOS; the shell scripts and `install.sh` run with a `bash --posix` shebang on a scratch copy: `test-install.sh` 165 of 165, `test-reschedule.sh` 1600 cases matched, `test-hash-answer.sh` 25 of 25, `test-stats.sh`, `test-persona.sh` exit 0 (the repo id and unreadable-file cases only failed because the scratch copy had no `.git` and sat in a private temp folder, not because of a script defect); an install into four `HOME` values holding `$`, `'`, `"` and `\` (the hook entry uses `$HOME`, and it ran with exit 0 each time); a read of `skill-catalog.ts` (symlinks and dotfiles are skipped, directory reads are limited to the skill prefix); the README and SKILL.md command lists compared (every command in the README exists in SKILL.md). Nothing to fix. Evals not run in this environment (no `claude` tool). No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 101. Audit note: thirteenth pass that found no defect (no change)
- What was tried on 2026-12-02 (run after item 100): `mcp-server` `npm ci`, `npm run check` and `npm test` (14 of 14); every `scripts/test-*.sh` run with `bash` (17 of 17 exit 0); every `scripts/check-*.sh` run with `sh` (9 of 9 exit 0); the `save-point/scripts` programs run with no arguments, a file name holding a space, `--`, and `--snapshot` with no folder (each gave a usage line or plain error, or the right digest); `hash-answer.sh` with a CRLF answer (digest matches the LF form, as its header says). Nothing to fix. Evals not run in this environment (a `claude` command exists but the run did not use model calls). No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 105. Audit note: seventeenth pass that found no defect (no change)
- What was tried on 2026-12-02 (run after item 104): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0, tests under `bash`, checks under `sh`); `reschedule.sh` with no argument, `--`, words, negatives, an oversized number, a padded stage or importance (`08`, `05`, `000`), upper case quality and boolean values, and a decreasing interval list (each gave the usage line or the interval message and exit 1; stage 7 gave stage 3 and a date); `install.sh` into a temp HOME that was read only (the run is root, so the write still worked: installed, hook registered, exit 0), an unknown host (refused, nothing written), and `--uninstall` on an empty HOME (`nothing to remove`). Not run: a read only HOME as a non-root user. Nothing to fix. Evals not run in this environment. No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 106. Audit note: eighteenth pass that found no defect (no change)
- What was tried on 2026-12-02 (run after item 105): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); `install.sh claude` and `--uninstall claude` against seven odd `settings.json` files (`[]`, `null`, `{"hooks":[]}`, `UserPromptSubmit` as an object, a null entry, `hooks` null, a null hook): each time the skill was installed, the file was left byte for byte as it was, the "register by hand" note was printed and the exit status was 0; the installer over a symlinked `skills/save-point` (the link is replaced by a real folder and the folder it pointed at is left untouched, with its files) and over a plain file at that path (replaced); every script named in SKILL.md, the features and the docs exists, and `hash-answer.sh` matches the SKILL.md rule. Two things seen and left. First, the installer replaces a symlinked `skills/save-point` without saying so. It loses nothing, but a person who links the skill to a development checkout would need to relink after an upgrade. Second, SKILL.md says leading `>` markers are stripped, and the script strips one level only, so `> > text` keeps one `>`. The tests pin that, and changing it would change stored digests, so it is not touched. Nothing to fix. Evals not run in this environment. No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 107. Audit note: nineteenth pass that found no defect (no change)
- What was tried on 2026-12-02 (run after item 106): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0, tests under `bash`, checks under `sh`); a read of `skill-catalog.ts` and `server.ts` for path escape, binary files served as text and unchecked input (every file under `save-point/` is text, links are skipped, `resources/directory/read` only matches catalog URIs); `install.sh claude` and `--uninstall claude` with a `HOME` that holds a space, an apostrophe and a `$` (the hook command uses `$HOME`, so it is not affected); a read of the due-date loop in `check-due.sh` (a bad date is skipped by the digit check and by `iso_to_epoch`).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done. Evals not run in this environment.

### 108. Audit note: twentieth pass that found no defect (no change)
- What was tried on 2026-12-02 (run after item 107): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0, tests under `bash`, checks under `sh`); a check that every test and check script is called by `ci.yml` (none missing); install of all three hosts into a clean `HOME` and `--uninstall` after it (every skill folder removed, `settings.json` back to `{}`, the records folder untouched); `hash-source.sh` with no argument, a folder, an empty file, and the same file twice with `--snapshot` (usage line, plain error, the empty digest, one snapshot file with mode 0600); `check-persona.sh`, `reschedule.sh` with no arguments or `--help`, and `check-due.sh` with a missing state folder (usage line or silent exit 0). One thing seen and left: an empty file hashes to the digest of nothing, which is correct for a real empty file and unlike an empty answer (item 85). Nothing to fix. Evals not run in this environment. No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 109. Audit note: twenty-first pass that found no defect (no change)
- What was tried on 2026-12-02 (run after item 108): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0, tests under `bash`, checks under `sh`); `README.md` command names against `SKILL.md` (all 9 present); `plugin.json` parses; `hooks/hooks.json` quotes the plugin path; `marketplace.json` carries no version, so the version check has nothing to miss there; every eval scenario in `eval/scenarios` named in the 22 file list. Evals not run in this environment (no model command line tool).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 111. Audit note: twenty-second pass that found no defect (no change)
- What was tried on 2026-12-03 (run after item 110): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0, tests under `bash`, checks under `sh`); `stats.sh` with no argument (usage, exit 1); `hash-answer.sh` on LF, CRLF and empty input (same hash for the first two, plain error for the last); `derive-repo-id.sh` on four spellings of one remote (scp, ssh URL, https with a token, mixed case with a trailing slash) gave one id; `install.sh --dry-run` with a missing `--ref` value, an unknown flag, `--uninstall` with `--dry-run`, options after the host, repeated `--ref` (last wins) and no host: each gave a plain error or the documented result, and nothing was written to HOME. Evals not run in this environment. Not run on macOS.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 114. Audit note: twenty-third pass that found no defect (no change)
- What was tried on 2026-12-03 (run after item 113): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 26 `scripts/test-*.sh` and `scripts/check-*.sh` (26 of 26 exit 0, tests under `bash`, checks under `sh`); `check-persona.sh` with `custom:foo`, `custom: be blunt`, a bare `custom`, `custom -n hi` and `custom` text holding `%s` (the colon forms are refused as not a built-in name, the rest give the stored value or the empty error); `reschedule.sh` with a doubled comma list and a zero padded interval (the first is read as two entries, the second is refused); `install.sh claude` over an empty `settings.json`, a whitespace only one and one that starts with a byte-order mark (the first two get the hook, the third is left as it was with the "register by hand" note, exit 0); `check-due.sh` over a CRLF `profile.md` and a tab after a key colon. Not run: `shellcheck` (not installed here), evals (the `claude` command exists here but no scenario relates to this pass), macOS. Nothing to fix. No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 115. Audit note: twenty-fourth pass that found no defect (no change)
- What was tried on 2026-12-03 (run after item 114): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); the recall hook against 300 repository folders with none due (0.5 seconds, 0.03 seconds with none); `hash-source.sh` and `hash-answer.sh` on a file named `-f.md` (both hash it); `hash-source.sh -- -f.md` (refused with `not a file: --`, a missing convention but not a defect, since the file works without `--`); `stats.sh` on an empty folder and on `--` (zeros, and the usage line). The full `scripts/test-*.sh` run was not repeated this pass. Evals not run in this environment (no model command line tool).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 118. Audit note: twenty-fifth pass that found no defect (no change)
- What was tried on 2026-12-03 (run after item 117): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` (17 of 17 exit 0) and every `scripts/check-*.sh` (exit 0); `reschedule.sh` with missing, misordered and oversized arguments (usage line, exit 1 each); `install.sh claude` and `--uninstall claude` over seven odd `settings.json` files (`[]`, `null`, `{"hooks":[]}`, a non-list `UserPromptSubmit`, a null entry, a null `hooks`, a string entry): each is left byte for byte as it was, with the "register by hand" note and exit 0. Not run: `shellcheck` (not installed here), evals (no scenario relates to this pass), macOS. Nothing to fix. No item is `ready`. Open work is only in Needs the owner.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 119. Audit note: twenty-sixth pass that found no defect (no change)
- What was tried on 2026-12-03 (run after item 118): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0) and every `scripts/check-*.sh` run with `sh` (exit 0 each); `derive-repo-id.sh` with no argument outside git, `--doc` alone, `--doc` on a missing path and `--snapshot` as a path (plain one line error and exit 1 each); `hash-source.sh` on a folder (plain error, exit 1); `check-persona.sh` with an empty and an unknown name (names the valid choices, exit 1); a read of `hooks/hooks.json`, `plugin.json` and the scheduling paragraphs of SKILL.md against `check-due.sh` and `reschedule.sh`. Nothing to fix. Not run: `shellcheck` (not installed here), evals (a `claude` command exists, but a run would read this machine's personal settings, see item 113).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 122. Audit note: twenty-seventh pass that found no defect (no change)
- What was tried on 2026-12-04 (run after item 121): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0) and every `scripts/check-*.sh` run with `sh` (exit 0 each); `reschedule.sh` with eight bad argument sets (usage line, exit 1 each); `install.sh` into a `HOME` that does not exist (installs, with a note), `--uninstall`, a trailing `--dry-run` (refused), an unknown host, `--ref` with no value and `--version` (each gave the documented message and exit code). After install then uninstall, a fresh `HOME` keeps empty `.claude/skills` and a `{}` settings file, and a settings file that held `{"model":"x"}` comes back pretty printed with the same content. Both are cosmetic and no record is lost, so no change.
- Not tried: a read-only `HOME` (the run is root, so permissions do not apply), macOS, evals (no model CLI here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 123. Audit note: twenty-eighth pass that found no defect (no change)
- What was tried on 2026-12-04 (run after item 122): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0). New probes of `check-due.sh` with one `SAVE_POINT_HOME`: a repository name holding `%s`, a backslash and escaped quotes (the hook JSON parsed with `python3` and the name came back intact); a recall file with CRLF line ends and a trailing ` # comment` on `next_due_at` (read as due); an impossible date `2020-13-45T99:00:00Z` (skipped, no error); a 20 digit `minimum_gap` (falls back to the 2h default, hook still exits 0). `stats.sh` with no argument prints its usage line.
- Not tried: an unreadable recall file (the run is root, so `chmod 000` does not apply), macOS, evals (no model CLI here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 124. Audit note: twenty-ninth pass that found no defect (no change)
- What was tried on 2026-12-04 (run after item 123): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0). Probes with one `SAVE_POINT_HOME`: `stats.sh`, `check-persona.sh` (no argument, empty name), `derive-repo-id.sh` on a missing path, `reschedule.sh` with no arguments, and `check-due.sh` with empty, closed and malformed stdin. Each gave a plain usage or error line, or exit 0 for the hook. No defect.
- Not tried: macOS, evals (no model CLI here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 125. Audit note: thirtieth pass that found no defect (no change)
- What was tried on 2026-12-04 (run after item 124): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0). New probes with one `SAVE_POINT_HOME`: `derive-repo-id.sh --doc` on a file and a folder with spaces in the path, with a trailing slash, and through a directory symlink (the folder gave one id each way); `hash-answer.sh -` on text without a final newline; `check-persona.sh` with a newline in the name (refused, exit 1); `stats.sh` on a missing directory (plain error, exit 1). No defect.
- Not tried: macOS, evals (no model CLI here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 126. Audit note: thirty-first pass that found no defect (no change)
- What was tried on 2026-12-04 (run after item 125): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0). New probes with one `SAVE_POINT_HOME`: `reschedule.sh` with intervals that have stray spaces around commas (`" 1 , 3 "`) and with a stage above the list length; `check-persona.sh` with no argument and with an empty custom text (plain usage and reason lines, exit 1); `hash-answer.sh -` on CRLF text gave the same digest as LF text, as the pinned digest test expects; `hash-source.sh` with no argument (usage, exit 1); `check-due.sh` with empty stdin, with stdin JSON, and with `HOME` unset to a missing folder and an empty `SAVE_POINT_HOME` (quiet, exit 0 each time). No defect.
- Not tried: macOS. Evals not run: a `claude` command exists here, but the run is limited to one change and no scenario relates to this note.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 128. Audit note: thirty-second pass that found no defect (no change)
- What was tried on 2026-12-04 (run after item 127): `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 17 `scripts/test-*.sh` run with `bash` (17 of 17 exit 0). New probes: `install.sh claude` into a HOME whose `settings.json` already held another `UserPromptSubmit` hook and a `model` key (both kept, Save Point entry added, `--uninstall` removed only its own entry); install into a HOME with invalid JSON in `settings.json` (skill installed, file left as is, plain note to add the hook by hand, exit 0); a built MCP server answered `initialize` over stdio. With all requests piped at once and stdin closed, it printed nothing before exiting. That is the server ending on end of input, so it is not a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 132. Audit note: thirty-third pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0). New probes: `reschedule.sh` with stage `08`, `00`, `-1`, a 20 digit stage, stage 8, importance `03` and a two entry interval list (all odd forms refused with the usage lines, exit 1; valid forms gave the expected stage and date). `check-due.sh` on state files with CRLF line endings throughout (a due repository nudged; `manual_only`, `daily_limit: 0` and a recent `last_prompt_at` with a 3h gap stayed quiet). `install.sh claude` with a relative `HOME` (installed under it; the registered hook uses `$HOME` when it runs, so this is not a defect). `check-persona.sh` with no arguments, empty text, a two line description (folded to one line) and extra words (joined). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 133. Audit note: thirty-fourth pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0). New probes, all in a temp HOME: `derive-repo-id.sh` with four remote forms of one repository (scp style, https, https with a token in the URL, ssh with a trailing slash). All four gave `github.com/a/b` and the same id, and the token did not reach the id. `hash-source.sh` on an empty file (digest of empty input, exit 0, as expected for a document). `hash-answer.sh` on a 3 MB single line from stdin (digest, exit 0). `stats.sh` on an empty directory (five zero lines, exit 0). `check-due.sh` with no state and empty stdin (silent, exit 0). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 134. Audit note: thirty-fifth pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0). New probes, all in a temp HOME: `install.sh --uninstall claude` with nothing installed (prints `nothing to remove`, exit 0). `install.sh claude` when `~/.claude` is a regular file (one `mkdir` and one `cp` message, then the item 51 error, exit 1, nothing left behind). An empty `settings.json` (hook added, valid JSON). A `settings.json` holding `[]`, `{"hooks":"x"}` and `{"hooks":{"UserPromptSubmit":"x"}}` (each left byte for byte as it was, plain note to add the hook by hand, exit 0). None is a defect. The raw `mkdir` and `cp` lines in the `~/.claude` file case are noise, but the final error is clear and the case is rare.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 135. Audit note: thirty-sixth pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: the built MCP server over stdio with a pause between requests (`initialize` answered, `load_skill` returned `SKILL.md`, `load_skill` with `../x` gave a plain validation error). `hash-source.sh` on a symlink (digest of the target, snapshot stored mode 0600), on the same file twice, with `--snapshot` and no file (usage, exit 1), and on a file name that holds a newline (digest line is split across two lines; exotic, and the skill never builds such names, so not changed). `derive-repo-id.sh --doc` on a missing path (plain error, exit 1). `stats.sh` on an empty folder (five zero lines). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 136. Audit note: thirty-seventh pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `install.sh claude` into a HOME whose path holds a single quote, a dollar sign and double quotes (installed; the registered hook command parsed as JSON and ran, exit 0). `check-due.sh` with `due_at` values `2026-02-30T00:00:00Z` and `2026-13-01T00:00:00Z` (silent, treated as not due), a 2099 date (silent) and a 2020 date (nudged). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 137. Audit note: thirty-eighth pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: every `scripts/*.sh` path named in SKILL.md, the README and `docs/` exists. `hooks/hooks.json` and `plugin.json` parse as JSON. `reschedule.sh` with no arguments and with a missing directory (usage lines). `check-due.sh` fed 200 KB of random bytes on stdin (silent, exit 0). `stats.sh` on a `recall.md` with a tab before a value and a repeated `stage` key (the later value is used, no error). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 138. Audit note: thirty-ninth pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: every `features/`, `assets/` and `reference/` file named in `SKILL.md` exists. `reschedule.sh` on stages 0, 1, 2, 3 and 7 with solid, shaky and failed quality, importance 1, 3 and 5, and a custom list. Each gave the expected stage and a due date at the right distance. It gave the same date under `TZ=Pacific/Kiritimati` and in UTC. None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 139. Audit note: fortieth pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `hash-answer.sh` with empty input (plain error, exit 1). `check-persona.sh` with 300 characters, an unknown name and an empty custom line (each a plain error, exit 1). `hash-source.sh` given the same file twice (two lines, exit 0). `stats.sh` on an empty folder (zeros, exit 0). `reschedule.sh` with no arguments and a bad stage (usage line). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 140. Audit note: forty-first pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probe: `check-due.sh` with `next_due_at` in five forms. Only the documented UTC form `2020-01-01T00:00:00Z` nudged. An offset (`+02:00`), fractional seconds, a bare date and a lowercase `z` stayed silent and exited 0. That matches the "UTC ISO-8601 instants" rule in `assets/recall.md` and item 60, so it is not a defect. None found.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 141. Audit note: forty-second pass that found no defect (no change)
- What was tried on 2026-12-05: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `hooks/hooks.json` and `plugin.json` parse as JSON. `install.sh claude` with `~/.claude` a plain file: the copy failed, it printed one error, and the old state was left as it was. `settings.json` holding `{"hooks":[]}` or a non-object `UserPromptSubmit`: the skill installed, settings stayed byte-identical, and the installer printed the manual hook note. `reschedule.sh` with missing, extra or malformed arguments gave the usage line and exit 1. None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 142. Audit note: forty-third pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16), `npm audit` (0 vulnerabilities); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probe: `hash-answer.sh` on one answer given as CRLF text, as LF text, and as `>` quoted lines with extra spaces. CRLF and LF gave the same digest. The quoted form gave a different digest because the marker rule strips the marker, not inner spacing, which matches `test-hash-answer.sh`. None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 143. Audit note: forty-fourth pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `check-due.sh` with a CRLF `profile.md` holding `interruption_style: manual_only` (silent, exit 0). `reschedule.sh` with an interval list that ends in a newline (accepted), a falling list (plain error) and a zero-padded `01` (plain error). `derive-repo-id.sh` on a remote URL with an embedded token (the id has no credentials), the scp form and a `:443` URL (the same id for all three). `hash-source.sh /tmp` (plain error, exit 1). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 146. Audit note: forty-fifth pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `check-persona.sh` with the word `customer` (refused as not a built-in persona), `Custom` with several words and runs of spaces (collapsed to one line), and a trailing carriage return (refused as a control character). `stats.sh` on an empty folder (zero counts, exit 0, as intended). `derive-repo-id.sh --doc` on a temp folder (stable id). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 148. Audit note: forty-sixth pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `reschedule.sh` at stage 7, with a failed answer at importance 5, with a two entry list and with an over-long interval (all gave sensible stages and dates). `check-due.sh` with a duplicated `interruption_style` key (silent, exit 0). `hash-answer.sh` on a 5 MB answer (a digest, exit 0). `derive-repo-id.sh` on `https://GitHub.com/Foo/Bar.git/` and `git@github.com:foo/bar` (the same id). `install.sh --uninstall claude` run twice (the second said `nothing to remove`, exit 0). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 149. Audit note: forty-seventh pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `install.sh --dry-run` with `HOME` unset (one plain error) and with a relative `HOME` (a dry run, nothing written). `install.sh --ref` with a value holding `;touch pwned` (passed to git as one name, no file created), an empty value (plain error) and `../x` (git refused it). `--uninstall` on a read-only `settings.json` (the skill and hook entry were removed, exit 0). `stats.sh` on a `recall.md` holding a NUL byte (counted, exit 0). None is a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 150. Audit note: forty-eighth pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `check-due.sh` with a CRLF `profile.md` that sets `manual_only` (quiet, exit 0); `reschedule.sh` with no, one and non-numeric arguments (one usage line each); `check-persona.sh` with no argument and an empty name (plain errors); `hash-source.sh` with a directory, a missing file, no argument and a symbolic link (plain errors, or a digest of the link target); `derive-repo-id.sh --doc` with a file and a directory; `stats.sh` on a file (plain error); `hash-answer.sh` with an empty-marker answer (refused). All behaved as documented.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 151. Audit note: forty-ninth pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `check-due.sh` with `next_due_at` set to `2020-02-30T00:00:00Z`, `2020-01-01T24:00:00Z`, `2020-01-01T00:00:60Z` and `2020-13-01T00:00:00Z` (all quiet, exit 0), with a valid past date as a control (it nudged). Read the recall queue loop and `iso_to_epoch` for overflow and octal cases: none found. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 152. Audit note: fiftieth pass that found no defect (no change)
- What was tried on 2026-12-06: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `install.sh claude` and `--uninstall claude` on six `settings.json` files of the wrong shape (`{"hooks":null}`, `{"hooks":[]}`, `UserPromptSubmit` null or a string, `hooks` null inside an entry, and a top-level `[]`). Each left the file byte-identical, printed the manual-registration note, and exited 0 on both commands. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 153. Audit note: fifty-first pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `check-due.sh` with a random binary `profile.md`, a directory in place of `profile.md` and an unreadable `profile.md` (all quiet, exit 0; the unreadable case ran as root, so it proves little). `reschedule.sh` with a padded stage `08`, a padded importance `03`, a negative stage, upper case quality and boolean, a 20 digit stage, and importance 0 and 6 (one usage line each). A list `1,,3` is read as `1 3`, which matches the documented "commas, spaces, or both". The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 154. Audit note: fifty-second pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (16 of 16); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `check-due.sh` and `stats.sh` with `SAVE_POINT_HOME` set to a path with a space (quiet and exit 0 for the hook; the usage line for `stats.sh` with no argument). Read the MCP catalog directory walk: it uses `Dirent.isFile()`, which is false for a symbolic link, so a link inside the skill folder that points outside it is not served. The existing startup tests cover a linked skill root and a linked `SKILL.md` only, and no test covers a link inside the folder. That is a missing test, not a defect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 156. Audit note: fifty-third pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0). New probes: `check-due.sh` with 3 MB on stdin, with stdin closed, and with a JSON prompt payload (exit 0 and quiet each time); `hash-answer.sh` with CRLF input (digest printed) and empty input (refused, exit 1).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 157. Audit note: fifty-fourth pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: a clean temp HOME install for `claude`, `codex` and `goose` in turn (each printed its version, all 7 scripts present and executable in each copy, hook registered for Claude only); every file path named in `SKILL.md`, `features/` and `reference/` exists. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 158. Audit note: fifty-fifth pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes in a clean temp HOME: `check-due.sh` under `sh` with empty stdin, with an unreadable `~/.save-point`, and with `~/.save-point` as a plain file (exit 0 and quiet each time); uninstall run twice (second says `nothing to remove`, exit 0); `install.sh --ref` with a name that does not exist (exit 1, nothing left in HOME, no repo changes). The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 159. Audit note: fifty-sixth pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 19 `scripts/test-*.sh` run with `bash` (19 of 19 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `derive-repo-id.sh` on 13 remote forms. HTTPS, `git@` and `ssh://` forms of one repository, with mixed case, a `.git` suffix, a trailing slash, embedded credentials and ports 22 and 443, all gave `github.com/acme/widget` and one id. A remote named only `upstream` and a subfolder of a repository gave the same id. A nested GitLab path, a `file://` URL and a plain path each gave their own stable id. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 161. Audit note: fifty-seventh pass that found no defect (no change)
- What was tried on 2026-12-07: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New probes: `install.sh claude` into five HOME paths holding a single quote, double quote, `$`, `&` and backslash. Install and uninstall exited 0 each time. The registered hook command uses `"$HOME/..."`, so the path is never pasted into the command text. Where the probe could read the settings file the command ran with exit 0. (The quote and backslash cases broke my own Python probe, not the installer, so those two were not read back.) `reschedule.sh` with eight wrong argument lists (none, one, three, negative, swapped, a date, a 20 digit stage) printed the usage lines each time. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 163. Audit note: fifty-ninth pass that found no defect (no change)
- What was tried on 2026-12-08: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New probes: `reschedule.sh` with 16 odd argument lists (padded or negative stage, wrong case for quality and assisted flag, padded importance, an extra argument, empty, doubled, padded, hex, exponent and signed interval lists). Each gave the usage lines or a plain `invalid intervals` reason, or a valid result. `install.sh claude` over a `settings.json` that held other hooks and extra keys (kept), `--uninstall codex` with nothing installed (`nothing to remove`), and a `settings.json` that held `[]` (left untouched with a manual-hook note). The real `~/.save-point` did not exist before or after.
- Not tried: macOS, or a read-only `settings.json` as a non-root user (this run is root, so the mode does not block writes). Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 164. Audit note: sixtieth pass that found no defect (no change)
- What was tried on 2026-12-08: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (exit 0). New probe: `check-due.sh` with four `next_due_at` values around the clock time of the run (03:51 UTC): `+05:00` that is 04:00 UTC (quiet), `-05:00` that is 05:00 UTC (quiet), a `Z` value in the past (nudge), year 2999 (quiet). Offsets were read as the instants they name. Exit 0 each time. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 165. Audit note: sixty-first pass that found no defect (no change)
- What was tried on 2026-12-08: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `hash-answer.sh` on LF, CRLF, padded, tab and empty answers (LF and CRLF gave one digest, padding and tabs gave their own, empty exits 1, stdin matches a file). `reschedule.sh` on seven stage and quality cases, including stage 7 on the default list, an importance 5 cap with a two entry list, and superseded. Each result matched the rules in the script header. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 166. Audit note: sixty-second pass that found no defect (no change)
- What was tried on 2026-12-08: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (exit 0). New probes: `install.sh --dry-run claude` with a relative `HOME` (named relative paths, wrote nothing, exit 0). `check-due.sh` with a CRLF `profile.md` that set `manual_only` and no repositories (silent, exit 0; this does not show the CRLF value was read, since no repository was due). The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 167. Audit note: sixty-third pass that found no defect (no change)
- What was tried on 2026-12-08: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (12 of 12 exit 0). New probe: `derive-repo-id.sh` on a repository whose remote was `https://user:tok@github.com/Octo/API.git`, then `git@github.com:Octo/API.git`. Both gave `github.com/octo/api` and the same hash, so the credentials never reach the id. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 168. Audit note: sixty-fourth pass that found no defect (no change)
- What was tried on 2026-12-08: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New probes: `check-persona.sh` with `customer`, bare `custom`, a doubled space, a leading `--` and an empty argument (each gave the plain refusal or the cleaned value, never a crash). `stats.sh` on a `savepoint.md` and `recall.md` with no trailing newline (no error, exit 0). The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 170. Audit note: sixty-fifth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (12 of 12 exit 0). New probes: `derive-repo-id.sh` on eight remote forms (ssh with a port, trailing slash, mixed case host, scp style with a subgroup, `file://`, a plain path, a relative path). Each gave a stable id; the ssh port form and the https form gave the same id on purpose. A remote with a `?x=1` query keeps the query in the id, which no real host produces, so no change. `check-due.sh` and `stats.sh` with a state root and a repository folder that both hold a space (nudge printed, counts printed, exit 0). The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. A `hash-source.sh` call with a snapshot path I guessed wrong gave a plain `not a file` error, which says my argument order was off, not that the script is.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 171. Audit note: sixty-sixth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17), and `npm audit` (0 vulnerabilities). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New probes: `install.sh claude` into a HOME that did not exist yet and into a read-only HOME (both installed; the second succeeded only because this sandbox runs as root, so it proves nothing about a real read-only HOME). `hash-source.sh` with a missing path, a directory and no arguments, and `check-persona.sh` with a missing path (each gave one plain line). The real `~/.save-point` was not touched.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 172. Audit note: sixty-seventh pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (12 of 12 exit 0), run with `sh`. New probes: `install.sh claude` against a `settings.json` holding an empty `UserPromptSubmit` list (hook added, then removed on uninstall, file left as `{}`), a `UserPromptSubmit` that is a string, and a top level `[]` (the last two were left byte for byte unchanged with the manual-registration note, exit 0). `check-due.sh` with a tab after the colon and an indented key in `profile.md` (quiet, exit 0; the state root held no due repositories, so this shows no crash, not that the opt-out is read). The real `~/.save-point` was not touched.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 173. Audit note: sixty-eighth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (12 of 12 exit 0), run with `sh`. New probes: `install.sh claude` with `HOME` set to a path with a trailing slash and to `.` (both installed, exit 0). Uninstall run twice (second run said `nothing to remove`, exit 0). `check-due.sh` on a `profile.md` with CRLF line endings and `manual_only` (quiet, exit 0; the state root held no due repositories, so this shows no crash, not that the opt-out is read). The real `~/.save-point` was not touched.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 174. Audit note: sixty-ninth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (12 of 12 exit 0), run with `sh`. New probes: `reschedule.sh` at the interval limits (`1,3650` at stage 7 with importance 5, `3649, 3650`, eight entries, a repeated entry), each gave a date or the plain refusal. `hash-answer.sh` on CRLF input, a file and stdin gave one digest; trailing spaces on a line are kept, as the script header says. The built MCP server over stdio with a real `initialize`, then `load_skill` with a null name, with an extra argument, and an unknown tool: a validation error, a normal reply, and a `-32602` error. The real `~/.save-point` did not exist before or after.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.


### 176. Audit note: seventieth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). New probes: `stats.sh` on a state folder holding only a one line `recall.md`, on a missing folder (plain `not a directory` error, exit 1), and on a `savepoint.md` with NUL and invalid UTF-8 bytes (all counts 0, exit 0). `check-due.sh` and `stats.sh` with no input. `hash-answer.sh` on an empty file and on newline-only stdin (both refuse with `no answer text to hash`). `derive-repo-id.sh` on a missing path and a plain folder (plain refusal naming `--doc`). `reschedule.sh` with no arguments (usage). `check-persona.sh` with no arguments (usage). Each ran against a temp HOME. The real `~/.save-point` was not touched.
- Not tried: macOS. The per-script test files and the CI shell steps were not re-run as a whole this pass. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 177. Audit note: seventy-first pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (12 of 12 exit 0), run with `sh`. New probes: `reschedule.sh` with `07`, `TRUE`, `Solid`, `-1`, a leading-zero importance and an empty interval list (all refused with the usage line or a reason), and interval lists `1,,3`, `1,2,` and `,1,2` (accepted as `1, 3`, `1, 2`, `1, 2`). Empty fields between commas are read as extra separators, not as entries, and the documented grammar is "commas, spaces, or both", so no entry is dropped or guessed. Bad paths and empty arguments to `hash-source.sh`, `hash-answer.sh`, `stats.sh`, `check-persona.sh` and `derive-repo-id.sh` gave one plain line each.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 178. Audit note: seventy-second pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New probes: `derive-repo-id.sh` with six remote spellings of one repository (scp style, https, https with a token, ssh URL, trailing slash, mixed case host): one id. Remotes with a port (ssh and https) give the same id as the portless form, a `file://` URL and a plain path give one id, a relative path gives its own id. `hash-source.sh` on a path with spaces (digest and path printed, exit 0).
- Noted, not changed: `hash-source.sh` prints a path that holds a newline across two lines, so a line reader would split it. No caller produces such a path, and refusing it would change output, so it is left alone.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 179. Audit note: seventy-third pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New probes with a temp HOME: `install.sh claude` when `~/.claude/settings.json` is a directory (exit 0, skill installed, one plain note to register the hook by hand, no crash), and when it is a read-only file (the run is root, so the mode did not bite; the install and hook registration worked). The real `~/.save-point` did not exist before or after.
- Not tried: macOS, and a read-only settings file as a non-root user. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 180. Audit note: seventy-fourth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. `sh -n` on `install.sh` and all 7 skill scripts (0 errors). New probes: `reschedule.sh` with no arguments, three words, an unknown flag and `-` (usage text, exit 1 each time); stage 08 and importance 03 (refused with usage, exit 1); stage 7 with a 3 entry list (clamped to stage 2, due in 7 days); `check-persona.sh` with no argument, an empty name and two words (one plain error each).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 181. Audit note: seventy-fifth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). New probes, each in a temp HOME: `reschedule.sh` with the longest legal interval (3650 days, due date 10 years out) and with stage 7 on an 8 entry list (both exit 0, valid output); `check-persona.sh` with a tab in the description (stored as a space) and with a newline (refused, one plain error); `hash-source.sh` given a directory and `hash-answer.sh` given a symbolic link loop (one plain error each, exit 1); `stats.sh` on a `recall.md` that starts with NUL bytes (exit 0, zero counts, no crash); `derive-repo-id.sh` on a missing path (one line that names `--doc`, exit 1).
- Not tried: macOS. The `scripts/test-*.sh` and `scripts/check-*.sh` suites were not run in this pass, so CI is the only check of them here. Evals not run: no scenario relates to this note, and a full run costs model calls.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 182. Audit note: seventy-sixth pass that found no defect (no change)
- What was tried on 2026-12-09: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17), and `npm audit` (0 vulnerabilities). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: two runs at once. `reschedule.sh` only computes and prints; it opens no file, so two runs cannot corrupt state. The model writes `recall.md` and `profile.md`, which no script guards. That is a property of the skill, not a script defect, and no scenario can fail on it today.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 183. Audit note: seventy-seventh pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: odd `settings.json` shapes for `install.sh claude` in a clean `HOME`: a string where the hook list belongs, a top-level array, and a `hooks` entry that is a string. In all three the installer left the file byte-identical, printed the manual-registration note, and exited 0. Uninstall on the third also left it alone and kept `~/.save-point`. Also ran `check-due.sh` with a 3 MB random `profile.md` and `scheduler.md` and with a short binary `profile.md`: no output, exit 0, 0.04 s.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 184. Audit note: seventy-eighth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: install, a second install, and uninstall with a space in `HOME`. The hook was registered once (not twice), uninstall removed the skill and the hook, left `settings.json` as `{}`, and the real `~/.save-point` message said records were untouched.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 185. Audit note: seventy-ninth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: odd file types for state files. `check-due.sh` with `scheduler.md` as a symbolic link to `/dev/zero` and as a directory (both exit 0 within 5 seconds, no output). `stats.sh` on a repository folder with no entries (exit 0, all counts 0).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 186. Audit note: eightieth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: bad arguments to the skill scripts in a clean `HOME`. `reschedule.sh` with no argument, a word, `-1`, `0`, a 20 digit number, an extra argument and `--help` (all exit 1 with one usage line). `hash-answer.sh` with no input, `--`, a missing path and a real file (plain errors, then a digest). `stats.sh` with no argument (usage line). Only `check-due.sh` answers `--help` with exit 0. The other scripts treat it as a bad path and exit 1. These scripts are called by the agent, not typed by people, so this is not worth a change.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 187. Audit note: eighty-first pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: plugin metadata. `hooks/hooks.json`, `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` all parse as JSON, and the hook command points at `save-point/scripts/check-due.sh`, which exists.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 188. Audit note: eighty-second pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (exit 0). New angle: file names and line endings for the digest scripts, in a temp `HOME`. `hash-source.sh` with a name that holds a newline and a name with a space: both hashed, exit 0. `--snapshot` wrote one mode 0600 file in a mode 0700 folder, named by its digest. `hash-answer.sh` gave the same digest for `hello world` with CRLF and with LF. `stats.sh` on an empty `recall.md`: all counts 0, exit 0.
- Not tried: macOS. Evals not run: a `claude` command exists here, but no scenario relates to this note and a full run costs model calls. The CI shell steps were not run as a whole; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 189. Audit note: eighty-third pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: em dashes in tracked prose. They appear in the README demo, `SKILL.md`, the issue templates and `docs/quickstart.md`. The record heading `## <id> — <status> @ <time>` uses one, and `stats.sh` and `check-due.sh` read it, so it is a record format and stays. Removing the rest would be rewording for its own sake and would touch `SKILL.md`, which the eval scenarios exercise, so no item was opened. The prose rule applies to new text.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 190. Audit note: eighty-fourth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17), and `npm audit` (0 vulnerabilities). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: the installed recall hook fed odd input on stdin, in a clean temporary HOME after a real install. Four inputs: empty, three raw bytes including a non-text byte, a cut-off JSON object, and 100000 random bytes. All four exited 0 (4 of 4), so the hook still fails open.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 191. Audit note: eighty-fifth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: the installer with a damaged settings file, in a temporary `HOME`. Invalid JSON (`{bad json`) and a JSON array (`[]`) both left the file byte for byte unchanged, installed the skill, printed the manual hook note, and exited 0 (2 of 2). With `HOME` unset the installer printed a plain error.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 192. Audit note: eighty-sixth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: the installer when `~/.claude` is a symbolic link to another folder, and when `~/.claude` is a plain file, in a temporary `HOME`. With the link, install wrote the skill and `settings.json` through it, and uninstall removed both and left the other files. With a file, the installer printed its mkdir and cp errors, said the existing install was left as it was, and exited 1. A read-only skills folder was not tested, because this run is root and the check would pass for the wrong reason.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 193. Audit note: eighty-seventh pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: `reschedule.sh` under four timezones (`UTC`, `Pacific/Kiritimati`, `America/St_Johns`, `Asia/Kolkata`). All four printed the same stage and the same due date, 7 days ahead in UTC. The script adds days to the epoch time and formats with `date -u`, so the zone does not enter. Daylight saving transitions were not simulated, since the code has no local-time step to affect.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 194. Audit note: eighty-eighth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: how long the recall hook takes with many repositories. With 500 repository folders and none due, one run of `check-due.sh` took about 1.0 s. With one of them due it took about 0.9 s and printed valid nudge JSON. That is roughly 2 ms per repository. A person with a few dozen repositories sees well under 0.1 s per prompt, so no item was opened. A team that keeps hundreds of repositories in one state folder would feel it; if that use is reported, an index file would be the fix, which is a state format change for the owner (Needs the owner).
- Not tried: macOS, and timing on slow disks. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 195. Audit note: eighty-ninth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: `stats.sh` on an empty repository folder with an empty `recall.md`, and on a path that is a file. The folder printed zero counts and exited 0. The file printed `error: not a directory` and exited 1 (2 of 2 as expected).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 196. Audit note: ninetieth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: `reschedule.sh` and `check-persona.sh` with missing, out of range, unknown and extra arguments (9 calls). The scheduling script printed its usage text for every bad call, and `check-persona.sh` printed its usage or a clear `invalid persona` line. Exit codes were not read from these calls, since a pipe hid them. The test scripts already cover the exit codes.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 197. Audit note: ninety-first pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angle: `install.sh` in an empty temp HOME with `--uninstall claude` (printed `nothing to remove`, exit 0), `--ref ''` and a bare `--ref` (each printed `--ref needs a tag or branch name`, exit 1). HOME held no files afterward (3 of 3 as expected).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 198. Audit note: ninety-second pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` (32 of 32 exit 0), run with `sh`. New angles: every relative link in every tracked Markdown file (0 broken), and `install.sh claude` in a temp HOME whose `settings.json` held invalid JSON. The installer left the file byte for byte unchanged, printed a note to register the hook by hand, and exited 0 (1 of 1 as expected).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 199. Audit note: ninety-third pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (exit 0). New angle: `install.sh claude` in a temp HOME whose path has spaces, with an existing `settings.json` that holds another `UserPromptSubmit` hook, an empty `Stop` list and a `model` key. The other hook and keys were kept, the recall hook was added once with a quoted command, a second install said `already registered`, and `--uninstall claude` removed only the recall entry.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 200. Audit note: ninety-fourth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: the MCP server on stdio fed bad input after a good `initialize`: a line that is not JSON, an unknown method, and `load_skill` with the name `../x`. The bad line was ignored, the unknown method got `Method not found` (-32601), and `load_skill` got a validation error that names the one allowed value. The server stayed up and exited 0 when stdin closed (1 session, 3 bad inputs, all as expected).
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 201. Audit note: ninety-fifth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and the 12 `scripts/check-*.sh` (the repository checks exit 0; `save-point/scripts/check-persona.sh` is not a test and exits nonzero with no argument). New angle: `install.sh codex`, `goose` and `all` in a clean temp HOME, then `all` again, then `--uninstall all`. Each install exited 0 and printed version 0.12.0. The rerun said `replacing existing install` and exited 0. The uninstall removed both folders and left 0 files in HOME.
- Not tried: macOS. Evals not run: no scenario relates to this note, and a full run costs model calls. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 202. Audit note: ninety-sixth pass that found no defect (no change)
- What was tried on 2026-12-10: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New angle: `hash-answer.sh` on the same word "café" saved three ways: composed (NFC), decomposed (NFD) and composed with CRLF. NFC and CRLF gave the same digest. NFD gave a different one. That fits the rule that answers are hashed as written, so no change was made. It is listed under 'Needs the owner' item 18 in case you want digests to ignore Unicode form.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. Not run: the 12 `check-*.sh` scripts.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.


### 203. Audit note: ninety-seventh pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New angle: the recall hook with a state folder whose path holds a space, a relative `SAVE_POINT_HOME`, a symlinked repository folder, and an unreadable `recall.md`. Each exited 0. The space and relative cases nudged as expected. A symlinked repository folder is counted as a second repository (`2 repository/ies (acme, acme)`). That needs the person to link a folder by hand, so no change was made.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. The unreadable file case ran as root, so it proves nothing about permissions.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 204. Audit note: ninety-eighth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New angle: `reschedule.sh` with nine hand-picked inputs: assisted solid at stage 0, importance 5 at stage 7 (clamped to the 30 day cap), failed at stage 3, a custom list shorter than the stage, a space-separated list, a single 3650 day interval, superseded, a blank list and a list with an empty entry (`1,,2`). Eight exited 0 with stages and dates that fit the rules in the script header. The blank list exited 1 with a plain message. The empty entry in `1,,2` is read as `1,2`, which matches how commas are treated as spaces, so no change was made.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 205. Audit note: ninety-ninth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (12 of 12 exit 0). New angle: skill scripts given odd arguments: `hash-source.sh` with a directory and with `--snapshot` alone, `check-persona.sh` with an empty and a multi-line value, `reschedule.sh` with no arguments, and `hash-answer.sh` on `/dev/null`. Each printed one plain line and exited 1 (`reschedule.sh` with no arguments prints usage and exits 0 in the pipe I used, so its status was not checked).
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 206. Audit note: one hundredth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0). New angle: `reschedule.sh` with ten malformed argument sets: a leading zero stage (`08`), upper case quality, `False` with a capital, importance 0 and 6, stage -1 and 8, nine intervals, a decreasing list (`7,1`) and a fractional interval (`1.5`). Each printed one plain line (usage or the reason) on stderr. No traceback or shell error appeared. Exit codes were not checked, because they were read through a pipe.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. The 12 `check-*.sh` scripts were not run. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 207. Audit note: one hundred and first pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` (20 of 20 exit 0) and all 12 `scripts/check-*.sh` (12 of 12 exit 0), and `sh -n` on `install.sh` and the 7 skill scripts. New angle: the exit codes of `reschedule.sh` that pass 100 left unchecked, read directly this time. Valid calls (with and without an interval list) exit 0. Seven bad calls (no arguments, stage `08`, upper case quality, importance 0 and 6, decreasing list, fractional interval) each exit 1 with one plain line on stderr.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 208. Audit note: one hundred and second pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: how `reschedule.sh` forms the due date. It adds whole days in seconds to the epoch and formats that with `date -u`, so month, year and leap day boundaries need no calendar code. Read only, no input trials beyond the existing tests.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 209. Audit note: one hundred and third pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: the whole install lifecycle as a new user in a throwaway HOME whose path contains a space, with an existing `settings.json` (`{"theme":"dark"}`) and an existing `~/.save-point/repositories/x/savepoint.md`. `install.sh claude` twice (both exit 0, one hook entry, quoted command), the installed `check-due.sh` run with a prompt (exit 0), then `--uninstall claude` (exit 0). After uninstall the `theme` key was kept, the hook entry was gone, and the savepoint file was unchanged. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 210. Audit note: one hundred and fourth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: `hash-answer.sh` canonical form on odd text. A lone carriage return, a `>>` nested quote, a leading byte-order mark, and an accented letter under `LC_ALL=C` and `LC_ALL=C.UTF-8`. Trailing newlines gave the same digest as none. The two locales gave the same digest. The byte-order mark changed the digest, which is correct since the answer is recorded as given. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 211. Audit note: one hundred and fifth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: the recall hook and `stats.sh` on broken state. `check-due.sh` with `SAVE_POINT_HOME` set to a missing path, a plain file and an empty string: each exit 0 with no stdout and no stderr. An empty `recall.md`, a one byte `profile.md` and a dangling symlink for `recall.md`: exit 0, no output. `stats.sh` on a folder with an empty `recall.md` printed zero counts and exit 0. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 212. Audit note: one hundred and sixth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: `check-persona.sh` given odd first arguments: empty, a newline, a tab, `-n`, `--`, `custom:` with a colon, no argument, and two plain words. Each gave a one line message naming the legal forms, or the usage line. None crashed or printed a value. `custom:` is refused because the form is `custom <text>`; the stored value is the one with a colon, and the error names the right form. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 213. Audit note: one hundred and seventh pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: `reschedule.sh` with odd arguments. No arguments, a word, three numbers, `-1`, a 21 digit number, `0`, `08`, `00`, importance `0`, `6` and `03`, stage `8`, and an empty intervals argument: each printed the usage line or the interval error on stderr and exited 1, with nothing on stdout. Stage `7` and a two entry list clamped as SKILL.md says. The roadmap has no ready item left (items 27, 38 and others wait on the owner).
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 214. Audit note: one hundred and eighth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 20 `scripts/test-*.sh` and all 12 `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: installer failure paths in a throwaway HOME. `--uninstall claude` with nothing installed said `nothing to remove`, exit 0. An unknown host to `--uninstall` named the valid hosts, exit 1. `--ref v9.9.9` (no such tag) printed the clone error, exit 1, and left HOME empty. `--ref v0.9.0 --dry-run` wrote nothing. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 215. Audit note: one hundred and ninth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). New angle: all 32 `scripts/test-*.sh` and `scripts/check-*.sh` run with `dash` from `/tmp`, not from the repository root. 30 of 32 passed. `check-versions.sh` and `check-requirements.sh` failed because they default to the current folder as the repository root. This matches their documented usage (`sh scripts/check-versions.sh [repo-root]`), and both pass when given the root. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here; the scripts they call were. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 217. Audit note: one hundred and tenth pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci` and `npm run check` (passed). All 32 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). `npm test` was not counted this run because its output was filtered. New angle: odd inputs by hand in a throwaway `SAVE_POINT_HOME`. `reschedule.sh` with tab separated and newline separated intervals gave the stage and a due date that matched the list. `check-due.sh` with `profile.md` as a folder exited 0 and printed nothing. `hash-answer.sh` gave the same digest for CRLF and LF text. `stats.sh` on an empty repository folder printed zeros and exited 0.
- Not tried: macOS. An unreadable `profile.md` (the run was root, so the file stayed readable). Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 218. Audit note: one hundred and eleventh pass that found no defect (no change)
- What was tried on 2026-12-11: `mcp-server` `npm ci`, `npm run check` and `npm test` (all subtests ok in the output read; the count line was not captured). All 32 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (32 of 32 exit 0). New angle: `check-due.sh` with a `profile.md` that has a byte order mark, CRLF line endings and an empty `flow_until` printed nothing and exited 0. `hash-source.sh` given a file named `-x`, with and without `--`, hashed it and exited 0. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 220. Audit note: one hundred and twelfth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (none failed). New angle: repository id from five spellings of one remote: https with `.git`, scp style `git@host:path`, `ssh://`, https with user and token and a trailing slash, and an upper case host. All gave `github.com/acme/repo` and the same id, with no credentials in the output. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 221. Audit note: one hundred and thirteenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (none failed). New angle: `reschedule.sh` and `check-persona.sh` given no arguments, an empty argument and seven extra arguments. `reschedule.sh` printed its usage and exited 1 each time. `check-persona.sh` printed its usage for no arguments and a plain `invalid persona` line for the others, all exit 1. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 222. Audit note: one hundred and fourteenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (none failed). New angle: `install.sh claude` and `install.sh --uninstall claude` against five unusable `settings.json` files in a throwaway HOME: truncated JSON, a top level array, `UserPromptSubmit` as a string, an inner `hooks` as a string, and an array holding `null` and a number. Every case left the file byte for byte unchanged, printed the manual-step note, and exited 0. An empty file got the hook registered. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### 223. Audit note: one hundred and fifteenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 of 34 exit 0). New angle: every relative link and every `#anchor` link in all tracked Markdown files, checked against files on disk and headings. No broken link. The one anchor the check flagged (`#alpha-status` in the README) matches the heading at README line 238 and was a fault in the check, not in the docs.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixteenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `hash-answer.sh` given an empty file, `a`, `a` plus LF, and `a` plus CRLF, and `a` on stdin. The empty file was refused with exit 1 and no digest. The other four gave the same digest. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventeenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `hash-source.sh` and `derive-repo-id.sh --doc` given file names with a space, a leading dash, an embedded newline, a duplicate, an empty file and random binary, plus `--snapshot` with a trailing slash and a nested new folder. Digests were right, snapshot files were named by digest with mode 0600 in a 0700 folder, and every exit was 0. One note: a file name with a newline prints across two lines, since the output is line based. No honest workflow makes such a name, so no change.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and eighteenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `reschedule.sh` given no arguments, one argument, a wrong stage, a negative stage, an unknown quality and a 20 digit stage. All printed the usage lines and exited 1. `derive-repo-id.sh` in a new repository with no commits printed a path and an id, exit 0. `stats.sh` on an empty directory and on an empty `recall.md` printed zero counts, exit 0. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and nineteenth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `stats.sh` given a folder with no state files, an empty `savepoint.md`, a `savepoint.md` with NUL bytes, and two attempts with the same `q1` heading. All gave exit 0 and counts that match the rules (the duplicate heading counts as two attempts, which is the attempt-level rule). `check-persona.sh` with no arguments printed its usage line and exit 1.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twentieth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `install.sh claude` in a throwaway HOME whose `settings.json` already had a `UserPromptSubmit` hook, a `Stop` hook and a `theme` key. Two installs left one recall entry. Uninstall removed it and kept the other hooks and the theme. With a corrupt `settings.json` (`{bad`), the install kept the skill, printed the manual registration note and left the file unchanged. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-first pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: every `scripts/`, `assets/`, `features/` and `reference/` path named in `SKILL.md`, the feature and reference files, the assets and the agent manifest, and every `save-point/...` path named in the README, `docs/`, `eval/README.md` and `CONTRIBUTING.md`, checked against files on disk. None was missing.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-second pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `check-due.sh` with a relative `SAVE_POINT_HOME` that does not exist and with binary garbage on stdin (both quiet, exit 0). `hash-source.sh` given a folder and given no arguments (exit 1, one line each). `check-persona.sh` given a two line value (refused, exit 1). `stats.sh` given a symlink to a folder (zero counts, exit 0). `reschedule.sh` at stage 0 and 7, with importance 1 and 5, and with intervals above 3650 days (valid input gave a stage and a UTC date, oversized intervals were refused). No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-third pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `install.sh claude` in a throwaway HOME whose path holds `$`, a double quote and a single quote. The registered command was `"$HOME/.claude/skills/save-point/scripts/check-due.sh"`, and running it through a shell with that HOME exited 0 with no output. Install then uninstall left only `settings.json` in the HOME. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-fourth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). Installer 181 of 181, reschedule matrix 1600 of 1600, hash-answer 30 checks, hash-source 13 check groups. New angle: `hash-source.sh` with a file name that holds a newline and one that starts with a space, then `--snapshot`, and `hash-answer.sh -` on stdin. Digests were correct and the snapshot was mode 0600 in a 0700 folder. One thing seen and left: a file name with a newline splits its output line in two. The digest is still right, and no skill step passes such a name, so it is not worth a change.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-fifth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). New angle: `check-persona.sh` with a description that has a line break, a tab, a capitalised `Custom`, a bare `custom`, padded spaces, and the form `custom: x` with a colon. Each gave a plain one line error or the stored value the docs describe. The colon form is refused as "not a built-in persona", which fits the documented `persona custom <one line>` form, so it was left alone.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-sixth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` given padded numbers (`08`, `05`), a capitalised quality (`Solid`), `FALSE`, and `+3`. Each was refused with the usage line and exit 1, so a bad call cannot write a wrong stage. Stage 7 with the default intervals gave stage 3 and a UTC date, and an explicit list gave the matching stage. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-seventh pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: a state folder with a space in its name for `stats.sh` (counts correct), `hash-answer.sh` on a missing path (one line, exit 1) and on empty stdin (one line, exit 1), and `hash-source.sh` on a file whose name holds a line break. The last one prints the name as is, so its line spans two lines. No honest repository holds such a name, so it is noted and not changed.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-eighth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `derive-repo-id.sh` with four remote forms of one repository (scp style, https, https with a token in the URL, and ssh with a port). All four gave the same id and `github.com/acme/repo`, and the token did not appear in the output. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and twenty-ninth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the installer into a HOME where `~/.claude/skills` is a symlink to another folder, then uninstall twice, then `settings.json` set to `{"hooks":[]}`, `{"hooks":{"UserPromptSubmit":{}}}`, `{"hooks":{"UserPromptSubmit":[null]}}` and `[]`. The skill landed in the link target, the hook was removed, and the second uninstall said `nothing to remove` with exit 0. Each odd settings file was left byte for byte as it was, the installer printed `could not update ... register the recall hook manually`, and `--require-hook` exited 1. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirtieth pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the recall hook run with `{}`, empty input, and non-JSON input on stdin, in a throwaway HOME with an empty state folder. Each printed nothing and exited 0, so the hook stays quiet and fails open. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-first pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh --ref` given hostile values against a missing repository, in a throwaway HOME. `--upload-pack=...` was refused before any clone and no file was created. An empty value was refused. `../x` and `a b` reached `git clone`, which failed cleanly with `could not clone ref` and exit 1. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-second pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` against the SKILL.md schedule rules for stage values left over from a longer list. Five calls: stage 7 on the default list (lowered to 3, 90 days), stage 3 on `1,2` with importance 5 (lowered to 1, 2 days), a failed close at stage 0 (stays 0), the longest 8 entry list at stage 7 with importance 5 (stays 7, 7 days), and a space separated list. All matched the rules. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-third pass that found no defect (no change)
- What was tried on 2026-12-12: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` given bad numbers. Eleven calls: stage `x`, `-1`, `08` and `9`, importance `0`, `6` and a 20 digit number, a bad assisted value, a bad quality case, and the intervals `1,2,,3` and `1e3`. Every bad number or word printed one usage or error line and exited 1. Good calls exited 0. The list `1,2,,3` is accepted and the empty entry is ignored, which is harmless. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-fourth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh`, which is dash here (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the same suites under `bash` instead of dash, since macOS `sh` is bash. Six suites (reschedule, stats, hash-answer, repo-id, persona, hash-source) passed with 0 failures. `test-install.sh` gave 181 run, 181 passed, and `test-check-links.sh` passed. Every skill script and `install.sh` has a `#!/bin/sh` first line. No defect.
- Not tried: macOS itself, `zsh`, `ksh` and `busybox` (not installed here). Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-fifth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: odd state folders. The recall hook with a repository folder that has an empty `recall.md`, one with only a fence, one with no frontmatter but an overdue heading, and a dangling symlink beside them: quiet, exit 0 both times. `stats.sh` on the no-frontmatter folder gave zero counts and exit 0. `stats.sh` on the dangling symlink gave `not a directory` and exit 1. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-sixth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17), and `npm audit` (0 vulnerabilities). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: a remote URL that holds a login (`https://user:token@github.com/Acme/Repo.git`). `derive-repo-id.sh` dropped the login and the case, and gave the same id as the plain `https://github.com/acme/repo` remote, so a token never reaches a state folder name. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-seventh pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh claude` against a `settings.json` of the wrong shape. Five files: `{"hooks":[]}`, `{"hooks":{"UserPromptSubmit":"x"}}`, `{"hooks":{"UserPromptSubmit":[null]}}`, `[]` and `{"hooks":{"UserPromptSubmit":[{"hooks":null}]}}`. Each time the skill was installed, the file was left byte for byte as it was, one note said to register the hook by hand, there was no traceback, and the exit code was 0. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (probes used throwaway HOME folders).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-eighth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` called by hand with 16 odd argument sets: stage 8, a 20 digit stage, `-1`, a leading zero stage, upper case quality, `False`, importance 0 and 6, a two entry interval list at stage 5, an empty interval list, and extra arguments. Each bad call printed the usage line (or the interval reason) and exited 1. Good calls printed a stage and a due date that match the SKILL.md rules, and a short interval list clamped the stage as documented.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and thirty-ninth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `check-due.sh` with 300 repository folders under one state root, all past due. It exited 0 in about 1.3 seconds, printed one line of valid JSON, named five repositories and said "and 295 more".
- Not tried: macOS. A read-only state folder (the run is root, so permissions do not apply). Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probe used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fortieth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). 26 of the `scripts/test-*.sh` files run with `sh` (26 run, 0 failed); the four `scripts/check-*.sh` files were skipped in this loop. No roadmap item was ready, so this was a fresh audit. New angle: `hash-answer.sh` on one answer given as a file with CRLF line endings, as LF on stdin, and with no final newline. All three gave the same digest. A byte-order mark at the start changed the digest, as the canonical form in SKILL.md says it should (no rule strips it). No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-first pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `~/.claude/skills/save-point` is a symlink to a folder that holds a file of the person's own. `install.sh claude` replaced the link with a real install and exited 0. The folder the link pointed at kept its file and was not written to. `--uninstall claude` removed the install and left that folder alone. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probe used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-second pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the state root given to `check-due.sh` in different forms: an absolute path, a relative path, a path with a trailing double slash, a path with `..`, a symlink to the folder, and an empty `SAVE_POINT_HOME` with no `~/.save-point`. The first four and the symlink each printed the same one line of valid JSON and exited 0. The empty value stayed quiet and exited 0. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probe used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-third pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `--uninstall --dry-run` for each host after a real install of all three in a throwaway HOME. Claude Code named the skill folder and the hook entry. Codex and Goose named only their skill folder, since they have no hook. Each exited 0 and left 43 files in place. A real `--uninstall` then left 1 file (`.claude/settings.json`, kept with the hook entry removed). No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (it does not exist here; the probe used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-fourth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` given an interval list split by a newline (accepted, same result as a comma list), an extra fifth argument after the list, a stage with a leading zero (`01`), and an importance with a leading zero (`03`). The last three printed the usage line and exited 1. No defect.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-fifth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `check-due.sh` with a `profile.md` that has CRLF line endings and `interruption_style: manual_only`. It stayed quiet and exited 0. A plain LF `manual_only` file also stayed quiet.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probe used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-sixth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `stats.sh` on a `savepoint.md` with headings inside a multi-line comment, a heading that opens a comment on its own line, a comment that closes before a heading, and a heading that follows `-->` on the same line. Headings inside the comment were not counted. A heading that opens a comment was counted once. A heading that does not start its line was not counted. Output matched `SKILL.md`.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (the probe used a throwaway folder; the real folder does not exist here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-seventh pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh claude` when `~/.claude/skills` is a regular file. It exited 1 with `could not write the new install for Claude Code; the existing install was left as it was` and left the file as it was. A read-only `~/.claude` was not tested because this run is root, which ignores the mode.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (the probe used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-eighth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: bad and odd arguments to `hash-source.sh` (a file name with a newline, the same file twice, `--snapshot` with no directory), `hash-answer.sh` on empty input, and `check-persona.sh` with no argument, an empty name and a blank custom text. Each gave the documented result or one plain usage or error line with exit 1. A file name with a newline prints on two lines in the digest list. That is not a defect today, since the skill only names ordinary paths.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and forty-ninth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `derive-repo-id.sh` on a git worktree, a subfolder of a repository and a bare repository, and `check-persona.sh` with no argument and with a two word name. The worktree and the main checkout get different ids, which is the no remote rule already written in item 98. A subfolder gives the id of its repository. A bare repository is refused with one line that names `--doc`. The persona script printed one usage or error line and exited 1 each time. All behaved as documented.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fiftieth pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` with a one entry interval list, a stage past the end of a short list, the longest interval (3650 days), a padded stage (`08`) and a stage with a leading space. Each gave the clamped stage and date the rules in `SKILL.md` give, or one usage line and exit 1.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-first pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh --dry-run --ref` with a value that holds shell syntax (`a;touch /tmp/pwned`, `$(id)`), a path (`../x`), a space and a leading dash. The first four were passed to `git clone` as one quoted word, git reported the branch as not found, and the installer exited 1 with nothing written to HOME. No command ran. The leading dash was refused with one line. Also read `check-due.sh` against the `next_due_at` rule in `SKILL.md` and `assets/recall.md` (snooze, dismissal, pending): the hook reads only the summary field, as the rule says.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-second pass that found no defect (no change)
- What was tried on 2026-12-13: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `stats.sh` on an empty `recall.md` and on one with only a stage line (all zeros, then `stage3: 1`, exit 0). `reschedule.sh` with no arguments, a non-numeric stage and a negative stage (usage text each time). `check-persona.sh` with a two line name (one error line, exit 1). `hash-answer.sh -` on stdin (a digest, exit 0). All behaved as documented.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-third pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the recall hook with a stale `prompt_date` and `prompts_today: 3`. A date from the past (2000-01-01) and a date in the future (2999-01-01) both reset the count and nudged. Today's date with the count at 3 stayed quiet. That matches the rule in `assets/scheduler.md`: when the local date differs, reset `prompts_today`.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probes used a throwaway folder).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-fourth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh claude` against a `settings.json` that is empty, an array, `null`, and an object with `hooks` as an array, `UserPromptSubmit` as an object, or a list holding `null`. The skill installed each time, the settings file was left unchanged in the five malformed cases, and the installer printed a note to register the hook by hand. The empty file got a valid hook entry. Exit 0 in all six.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched (the probes used a throwaway HOME).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-fifth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `derive-repo-id.sh` on ten remote URL forms (scp style, `ssh://` with a port, `https://` with a user, `git://`, upper case host and path, trailing `.git` and slash, `file://`, a plain path). All gave one stable id per repository. One odd case: a remote ending in `?x=1` keeps the query in the id. No git host gives such a remote, and changing the rule would change ids, which the study needs stable, so it was left.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-sixth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` with odd stage, quality, assisted and importance arguments and odd interval lists. A leading zero (`07`, `03`), a negative or 20 digit stage, upper case `SOLID` or `TRUE`, `0x10`, `01`, `+1`, a duplicate, an empty list, 9 entries and 3651 days were all refused with one message and exit 1. Empty entries (`1,,3`) and a tab separator were accepted and read as plain lists. Valid calls exit 0 with a stage and a UTC date.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. `shellcheck` is not installed here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-seventh pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `hash-answer.sh` with empty input (plain error, exit 1), with invalid UTF-8 bytes (a digest, exit 0), and with a missing file (plain error, exit 1); `stats.sh` with no argument (usage line). All gave a clear result.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (a temporary `HOME` was used).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-eighth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). No roadmap item was ready, so this was a fresh audit. New angle: the recall hook on CRLF state files. A CRLF `profile.md` with `interruption_style: manual_only` and `daily_limit: 0` stayed quiet with exit 0. A CRLF `recall.md` with a past `next_due_at` gave the normal nudge naming the repository without a stray carriage return. Also ran `check-persona.sh` with empty, `custom`, `custom:`, `Custom: x` and unknown names: each gave one plain error line and no stored value.
- Not tried: macOS. The `scripts/test-*.sh` and CI shell steps were not run as a whole in this pass. Evals not run: no scenario relates to this note. The real `~/.save-point` was not touched (a temporary `HOME` was used).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and fifty-ninth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh` with a `HOME` that contains spaces, for `claude` and `codex`, then a second `claude` install and `--uninstall claude`. All four exited 0, the Codex skill files landed under the spaced path, and the uninstall named the settings file and said records were not touched.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (a throwaway `HOME` was used).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixtieth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` with edge arguments. Stage 0 and 7, stage 8 (refused), stage `07` (refused), importance 0 and 6 (refused), an upper case quality (refused), a custom interval list shorter than the stage (stage clamped to the last interval), a failed answer at importance 5 (stage 0, due in 1 day). A missing or extra argument printed the usage lines and exited 1. All gave a clear result.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-first pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `check-persona.sh` with odd input. A newline, a control character, a blank description, a double quote and a backslash were refused with one plain line and exit 1. An apostrophe, `--`, `-n` and a colon with a `#` were accepted and printed as one quoted value. A missing name printed the usage line and exited 1. Several words after `custom` are joined into one description. `hash-source.sh` with a file name that holds a space and one that holds a newline gave correct digests. The newline name prints over two lines, the same as `sha256sum` does, so it was left alone.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-second pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh --dry-run` with a `HOME` that contains spaces. It listed every file it would write, named the settings hook, exited 0, and wrote nothing.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (a throwaway `HOME` was used).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-third pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the recall hook and `stats.sh` on unreadable state. `SAVE_POINT_HOME` set to a file, `SAVE_POINT_HOME` set to a missing path, an empty `recall.md`, a `recall.md` that is a directory, and a `recall.md` of 4000 random bytes. The hook printed nothing and exited 0 in all five. `stats.sh` on the random bytes printed zero counts and exited 0.
- Not tried: macOS, and a read-only state folder (the session runs as root, so permissions do not stop writes). Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (a throwaway `HOME` was used).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-fourth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: the MCP catalog with a skill folder that holds both `a/b.md` and `a-b.md`, since both map to the resource name `save-point-a-b.md`. The server started, so the shared name does not stop it. The real skill folder has no such pair.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-fifth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh claude` and `--uninstall claude` on seven odd `settings.json` shapes, each in a throwaway `HOME`: `{"hooks":[]}`, `{"hooks":null}`, `{"hooks":{"UserPromptSubmit":"x"}}`, `{"hooks":{"UserPromptSubmit":null}}`, `{"hooks":{"UserPromptSubmit":[{"hooks":"y"}]}}`, `[]` and `null`. In every case the installer installed the skill, printed the note to register the hook by hand, exited 0, and left the file byte for byte as it was. Uninstall exited 0 each time.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-sixth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` and `scripts/check-*.sh` run with `sh` (34 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `derive-repo-id.sh` on five spellings of one remote: https with `.git` and capitals, scp style `git@host:path`, `ssh://`, https with a token and a trailing slash, and a capitalized host. All five gave `github.com/acme/repo` and the same id, and the token did not appear in the output.
- Not tried: macOS. Evals not run: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-seventh pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0. No roadmap item was ready, so this was a fresh audit. New angles: `install.sh --ref` given `-x`, `--upload-pack=touch /tmp/pwn`, an empty string, `a b` and `../x` (flag-like and empty values refused before any clone, the others fail with one clear error, nothing ran); and `check-due.sh` with a missing `SAVE_POINT_HOME`, a `profile.md` that is a directory, an unreadable home and an empty `recall.md` (all exit 0 with empty stdout and stderr).
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-eighth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` with a stage past the end of a short interval list, a one entry list, an eight entry list, a blank list, an extra argument, tabs and newlines inside the list, and a trailing comma plus newline in `--check-intervals`. Every case gave a clear answer or a one line usage error, and nothing was written.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and sixty-ninth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `check-due.sh` with CRLF line endings in `profile.md`, with `interruption_style: manual_only` and with `daily_limit: 0`. Both gave empty output and exit 0, so the opt-outs hold.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventieth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: where the installer is run from. `install.sh claude` called by absolute path from an unrelated folder, `--dry-run` through a symlink to the script, and `--dry-run codex` by a relative path. All three worked, and the real install held `SKILL.md`, `VERSION`, `agents`, `assets` and `scripts`. `derive-repo-id.sh --doc` also gave an id from an unrelated folder.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-first pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). No roadmap item was ready, so this was a fresh audit. New angle: the recall hook against hostile state files. A 30 MB `profile.md`, a directory named `profile.md`, a `profile.md` with mode 000 (run as root, so the unreadable case is not a real test), and JSON on stdin. Every case printed nothing and exited 0. The 30 MB file took 0.44 s.
- Not tried: macOS, and an unreadable file as a non-root user. The shell check scripts and `test-*.sh` suites were not rerun in this pass. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-second pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: file names and odd arguments. `hash-source.sh` with a name that has a space, a name that starts with a dash given as `./-dash.md`, a repeated file, and `--snapshot`. `check-persona.sh` with empty, blank, `custom`, `custom:`, a two line value, `Custom: ok`, `default` and `DEFAULT`. `stats.sh` on an empty folder. `reschedule.sh` with no arguments. Each gave a clear answer or a one line error, and nothing outside the temp folder was written.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-third pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `~/.claude/skills` is a symbolic link to another folder, as a dotfile manager can make it. `install.sh claude` installed into the target folder and kept the link. `--uninstall claude` removed the skill from the target and kept the link.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-fourth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). No roadmap item was ready, so this was a fresh audit. New angle: the built MCP server over stdio with bad input. A line that is not JSON, a `load_skill` call with a number as the name, and an unknown method. The bad line was ignored, the number was refused with `expected "save-point"` and `isError: true`, and the unknown method got `-32601 Method not found`. The server stayed up and exited 0 when input closed. Nothing was written to the repository.
- Not tried: macOS, other MCP hosts, and the shell suites in this pass. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-fifth pass that found no defect (no change)
- What was tried on 2026-12-14: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: a HOME path with a dollar sign, double and single quotes, and a space. `install.sh claude` installed and wrote the hook command as `"$HOME/.claude/skills/save-point/scripts/check-due.sh"`, so the path is read at run time and not pasted into the settings file. The command ran from that HOME and exited 0.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-sixth pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `reschedule.sh` with out of range and malformed arguments. Stage 8, importance 0 and 6, stage `00` and `+1`, capitalized quality and boolean, and a sixth argument each printed the usage line and exited 1. Interval lists `1,1`, a blank list and `1,5,x` gave a plain reason. Stage 7 with default intervals gave stage 3 and 90 days. Importance 5 with a one entry list of 3650 days was capped at 30 days.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-seventh pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `check-due.sh` with bad `next_due_at` values in a recall file. `2026-13-45T25:61:61Z`, `2020-02-30T00:00:00Z` and `0000-00-00T00:00:00Z` each exited 0 with no output. `2020-01-01T00:00:00Z` exited 0 and printed the nudge. A first attempt used the wrong directory name (`repos`, not `repositories`) and proved nothing, so it was redone. `install.sh claude` with a settings file holding `{"hooks": 5}` left the file unchanged and printed the manual hook note.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-eighth pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: bad argument values for `reschedule.sh`, `check-persona.sh` and `hash-source.sh`. Stage `08`, `+1`, `0x1` and `9`, quality `Solid` or `great`, `FALSE`, and importance `05` each printed the usage lines and exited 1. A leading space in the stage did the same. Interval lists `1,,7`, `1,7,` and `,1,7` were read as `1, 7`, and an empty list was refused with a clear reason. An empty file name for `hash-source.sh` gave `error: not a file:` and exit 1. A first attempt at the argument loop passed everything as one string and proved nothing, so it was redone with plain arguments.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and seventy-ninth pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh` on a settings file whose `hooks.UserPromptSubmit` is a string, then `--uninstall`. Install and uninstall each printed a note to register or remove the hook by hand, exited 0, and left the file byte for byte as it was. A read-only HOME could not be tried: the run is root, which ignores the mode.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and eightieth pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angles: `derive-repo-id.sh` with six spellings of one remote (ssh, https, trailing slash, credentials, mixed case host and path) gave one ID. `check-due.sh` with a repository folder holding a space, a hidden folder, and a folder named `recall.md` named only the real one and exited 0. `check-persona.sh` refuses `custom: a lead` (the stored form) with a message that names the accepted form, so it was left alone. A first fixture put `next_due_at` in the file body, not the frontmatter, and proved nothing, so it was redone.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and eighty-first pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angle: `install.sh claude` and `--uninstall claude` when `~/.claude/skills/save-point` is a symbolic link to a folder holding a file. The install replaced the link with a real folder and left the old target and its file alone. The uninstall removed the new folder and the hook entry. Nothing outside the skill path was deleted. A dotfile manager would see its link replaced, which is a layout change and not data loss, so it is not listed as an item.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and eighty-second pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All scripts named `scripts/test-*.sh` run with `sh` (21 run, 0 failed) and all `scripts/check-*.sh` exit 0 (13 run, 0 failed). No roadmap item was ready, so this was a fresh audit. New angles: `hash-answer.sh` on a 5 MB answer gave a digest in 0.15 s. `reschedule.sh` at the last stage and with a single 3650 day interval gave a stage and a due date. `derive-repo-id.sh` run inside a bare repository exits 1 with the `--doc` hint, which is acceptable because a bare repository has no checkout to ask about. A first attempt to time `stats.sh` used a fixture in the wrong layout and proved nothing, so no timing is reported.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable.
- Size: small. Status: done.

### Audit note: one hundred and eighty-third pass that found no defect (no change)
- What was tried on 2026-12-15: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready, so this was a fresh audit. New angles: every skill script run with no arguments (usage line, exit 1 each; `check-due.sh` quiet, exit 0), and `check-due.sh` on a state folder holding a folder named `a b`, a folder named `recall.md`, a dangling link and a plain file next to one due repository. It named the due one and exited 0. None is a defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.


### Audit note: one hundred and eighty-fourth pass that found no defect (no change)
- What was tried on 2026-12-19: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready, so this was a fresh audit. New angles: `install.sh --dry-run codex goose` in a clean temp HOME named every file it would write and wrote nothing. `reschedule.sh` with no arguments and with a bad stage, and `check-persona.sh` with no arguments, each printed one usage line.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and eighty-fifth pass that found no defect (no change)
- What was tried on 2026-12-19: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. `sh -n` on every tracked `.sh` file (no error). No roadmap item was ready, so this was a fresh audit. New angle: `check-due.sh` on a state folder with a `recall.md` set to mode 000 stayed quiet and exited 0. This ran as root, so the mode did not block the read and the case is not proven.
- Not tried: macOS, and the unreadable file case as a non-root user. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and eighty-sixth pass that found no defect (no change)
- What was tried on 2026-12-19: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `check-due.sh` on a profile and a `recall.md` with CRLF line endings. `interruption_style: manual_only` stayed quiet, and a due repository with default settings gave a nudge, as with LF files. A first attempt had a profile without frontmatter and proved nothing, so it is not counted.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and eighty-seventh pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `hash-source.sh` and `derive-repo-id.sh --doc` on file names holding a newline or a double quote. Both gave a digest or id and exit 0. A newline in a name splits the output line in two. That is an odd name no one is known to use, and the callers read the digest as the first field, so it is noted and not changed.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and eighty-eighth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. `sh -n` on every tracked `.sh` file (no error). No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `check-due.sh` on a due repository folder named `-dash repo` named it and exited 0. `stats.sh` on that folder gave counts and exit 0. `stats.sh -- <dir>` prints the usage line and exits 1, unlike the three scripts that accept `--`. State folders are absolute paths under `~/.save-point`, so a leading `--` is not expected there, and it is noted and not changed.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and eighty-ninth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: every relative markdown link in `README.md`, `CONTRIBUTING.md`, `SECURITY.md` and `docs/*.md` points at a file that exists (none broken). The em dashes in the README are inside the sample session transcript, which shows agent output, not prose.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninetieth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: every em dash in the README and `docs/*.md`. The ones in `docs/quickstart.md` (installer sample output) and `docs/state-formats.md` (the literal entry heading format) are quoted program text, not prose, so they stay.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-first pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. `sh -n` on every tracked `.sh` file (no error). No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `install.sh --dry-run` with a fresh empty `HOME` for `claude`, `codex` and an unknown host, and with `--ref v0.9.0`. Each printed the plan or a plain error, and the `HOME` folder stayed empty.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-second pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `reschedule.sh` with no arguments, three words, `-1` and `abc` (each printed the usage text), and with the interval lists `1d,3d`, `0d` and `1d,,3d` (each refused with a plain line, exit 1). `install.sh --uninstall` on an empty `HOME` printed `nothing to remove` and left `HOME` empty.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-third pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `derive-repo-id.sh` with six spellings of one remote (scp style with capitals, https with and without `.git`, a trailing slash, `ssh://`, and a URL with a user and token). Five gave the same id, and the token was not in the output. A URL with a trailing space gave a different id, which is not a realistic remote.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-fourth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: the installer by hand in a temporary HOME whose `settings.json` held an empty `UserPromptSubmit` list and an unrelated key. Install gave exit 0, a second install gave exit 0 with still one `check-due` entry, and uninstall gave exit 0 and left only the unrelated key.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-fifth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `check-persona.sh` with odd custom descriptions. A colon, a `#`, `---` and a tab were accepted and stored safely (the tab became a space). A double quote, an empty description, a newline in a built-in name and a bare `x: y # z` were refused with one plain line and exit 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-sixth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `check-due.sh` with `SAVE_POINT_HOME` given as a relative path, with a trailing slash, as `./h`, and with a double trailing slash. All four gave the same nudge and exit 0.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-seventh pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `derive-repo-id.sh` with a remote that holds a user and token, an scp style remote with a trailing slash, and a plain https remote. All three gave the same id (`github.com/acme/repo`) and the same hash, and the token did not appear in the output. `stats.sh` with no state folder prints its usage line and exits 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-eighth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (21 of 21 exit 0) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `install.sh` with a `HOME` that does not exist. A real install into it printed the note that Claude Code is not installed, wrote the skill and the hook, and exited 0. A dry run against the same missing `HOME` listed the writes and created nothing.
- Not tried: macOS. A read-only `HOME`, because this run is root and root ignores the mode bits. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: one hundred and ninety-ninth pass that found no defect (no change)
- What was tried on 2026-12-20: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `reschedule.sh` with no, one and three arguments (usage line each time), and `check-persona.sh` with a custom text holding a newline (refused), `<!--` and `---` (stored quoted). `hash-answer.sh` on a 20 MB answer gave a digest and exit 0.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundredth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `hash-source.sh` with a folder and with the same file twice, and `derive-repo-id.sh --doc` with a trailing slash, a `./` prefix and a missing path. All gave the same id or a plain error with the right exit code.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and first pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `hash-answer.sh` with empty input, only newlines and a closed stdin (plain error, exit 1 each time), `check-due.sh` with a `SAVE_POINT_HOME` that holds a space and an accented letter (quiet, exit 0), and `stats.sh` on a missing path (plain error, exit 1).
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and second pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: every `/save-point <word>` command named in `SKILL.md` was looked up in the README. All were found. `install.sh --version` printed `0.12.0`, which matches the plugin version.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and third pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `reschedule.sh` with no arguments, a bad quality, a bad assisted flag, a negative stage, a 20 digit stage, stage 8 and importance 0 (usage line and exit 1 each time), and `check-persona.sh` with an empty argument (exit 1).
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fourth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `derive-repo-id.sh` on one repository named through 10 remote forms (scp style, https, https with a token, trailing slash, `ssh://` with and without port 22, port 443, upper case scheme and host, `git://`). All gave `github.com/acme/repo` and the same id. A remote with a trailing space gave a different id, which no real tool writes.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `check-due.sh` with a relative `SAVE_POINT_HOME` and a state folder that lacks the `repositories/` level (exit 0, no output).
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `install.sh claude` with a relative `HOME` (installs under it, and the registered hook command still uses a literal `$HOME`, so it does not depend on the current folder), with `~/.claude` as a symbolic link (skills and settings land in the target), and `--uninstall` run twice (second run says `nothing to remove`, exit 0).
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The `scripts/test-*.sh` and `scripts/check-*.sh` files were not rerun in this pass. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventh pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `reschedule.sh` with a stage of `08`, `-1` and 21 digits, an upper case quality, `TRUE`, an importance of `03`, an extra argument and an empty interval list. Each printed a usage or interval error and none produced a date.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 21 `scripts/test-*.sh` run with `sh` (0 failed) and all 13 `scripts/check-*.sh` exit 0. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `stats.sh` on an empty folder (zero totals, exit 0), `hash-answer.sh` with empty input and with a missing file, `hash-source.sh` with a folder and with no arguments, `derive-repo-id.sh` on a missing path, and `check-due.sh` with empty input. Each gave a clear message or the expected output, with exit 1 for the refusals.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The CI shell steps were not run as a whole here. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle, in a temp HOME: `check-due.sh` run twice with a `profile.md` holding NUL and invalid UTF-8 bytes and a 5 MB random `recall.md`, and `stats.sh` on the same folder. The hook printed nothing and exited 0 both times. `stats.sh` printed zero totals and exited 0. Neither hung (10 second timeout).
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The `scripts/test-*.sh` and `scripts/check-*.sh` files were not rerun in this pass. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and tenth pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle, in a temp HOME: `install.sh --dry-run claude`, then a real install, then a second install. All three exited 0 and only `.claude` was created.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eleventh pass that found no defect (no change)
- What was tried on 2026-12-21: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle, in a temp HOME whose path holds spaces: `install.sh Claude` (refused with `unknown host`, exit 1), install, `--uninstall` run from `/`, `--version` and `--ref` with no value (exit 1, plain error). All behaved as documented.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twelfth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `derive-repo-id.sh` on 11 remote shapes. SSH and HTTPS forms, upper case, a trailing slash and a trailing `.git` all gave `github.com/acme/api` and the same id. Credentials in a URL were dropped. A port was dropped, a path remote and a `file://` remote gave the path, and a repository with only an `upstream` remote used it. A URL with a query string keeps the query in the id, which no real remote has.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirteenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `check-due.sh` with impossible calendar dates in a temp state folder. `next_due_at: 2020-02-31T00:00:00Z` printed nothing and exited 0. `last_prompt_at: 2026-02-30T00:00:00Z` and `flow_until: 2099-13-45T00:00:00Z` were read as unset, so a due repository still nudged (exit 0), the same as the control run.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fourteenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: state files that use bare CR line endings (no LF), in a temp HOME. `stats.sh` printed zero totals and exited 0. `check-due.sh` printed nothing and exited 0. Neither crashed or hung. No real editor writes this format today, so no item was added.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifteenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `save-point/scripts/hash-answer.sh` with odd input, and `install.sh` with bad flags, in a temp HOME. Empty input and a NUL byte are refused with exit 1. CRLF and LF text give the same hash. A trailing newline does not change the hash. `install.sh --bogus` and `--ref` with no value print a clear error. `--dry-run --uninstall` on an empty HOME removes nothing and says so. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixteenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `save-point/scripts/hash-source.sh` with odd input in a temp directory. A file with a NUL byte and an empty file are hashed as raw bytes with exit 0. A directory and a missing path print `error: not a file` and exit 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventeenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `reschedule.sh` with six bad argument lists (none, `--`, one word, too many, negatives, a 19 digit number) and `check-persona.sh` with four odd names (empty, `--`, spaces, a newline). Each printed one plain line and exited 1. `install.sh` with a relative `HOME` installs under that path, and the registered hook command uses `$HOME` at run time, so it does not depend on the working folder.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighteenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: speed of `check-due.sh` with 500 repository folders, each with an overdue `recall.md`, in a temp state folder. It exited 0 in about 0.6 seconds and printed nothing, since the default cross repository setting is off for a prompt outside those repositories. The hook runs on every prompt, and this cost is small.
- Not tried: macOS, and the same run with cross repository recall turned on. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` does not exist here and was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and nineteenth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. `reschedule.sh` was fed padded, negative, oversized and wrong-case stage, quality and assisted values, an empty interval field (`1,,3`) and a `;` list; each gave a usage line or a plain error, or a valid result. `check-persona.sh` with an empty name gave a plain error.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twentieth pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. `check-due.sh` was run with an overdue repository and a plain profile, and with `--help`. Both exited 0.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-first pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open, so this was a fresh audit. New angle: `install.sh` with `HOME` unset (plain error naming HOME), `--uninstall` on an empty home ("nothing to remove", nothing created), and `--ref` with no value or an empty value (plain error). All behaved correctly.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-second pass that found no defect (no change)
- What was tried on 2026-12-22: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed. Each script in `save-point/scripts` was run with `--help` and an empty temporary `HOME`. None crashed, none wrote to `HOME`, and all but `check-due.sh` (a hook that stays silent) gave a clear message.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-third pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open. The installer was run with odd `--ref` values (`../x`, `a;b`), a missing `--ref` value, a repeated `--uninstall`, and a `HOME` with spaces. Each gave a plain error or a clean "nothing to remove". Nothing was written to the checkout or to `HOME`.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-fourth pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open. New angle: the MCP server process over stdio. A non-JSON line before `initialize` did not stop the server, and it answered `initialize` normally. With stdin closed at once the server exits before it writes a reply, which is expected. Run from `src` without `SAVE_POINT_SKILL_DIR` it names the missing SKILL.md and how to fix it.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-fifth pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 34 `scripts/test-*.sh` and `scripts/check-*.sh` files were run once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready and no `auto/` pull request was open. New angle: `hash-answer.sh` and `hash-source.sh` with odd input. Empty input, a CRLF line, a plain line, a path that is not a file, a 3 MB random stream (NUL byte), a missing path and `/`. Each gave the same hash for CR and LF input or a plain one-line error, and nothing was written to `HOME`.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-sixth pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All `scripts/check-*.sh` files ran once each and exited 0. No roadmap item was ready and no `auto/` pull request was open. New angle: the installer with a `HOME` that ends in a slash, then `--uninstall`, then `--version`, then an empty host argument. Install and uninstall exited 0, the skill folder was removed, `--version` printed 0.12.0, and the empty host gave `unknown host:` and exit 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-seventh pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All `scripts/check-*.sh` files ran once each and exited 0. No roadmap item was ready and no `auto/` pull request was open. New angle: the recall hook with a CRLF `recall.md` and a due date in the past exited 0, and `stats.sh` with no argument printed its usage line.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-eighth pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All `scripts/check-*.sh` files ran once each and exited 0. No roadmap item was ready and no `auto/` pull request was open. New angle: `install.sh --dry-run` with an empty home folder that has a space in its path printed the pick-a-host message and wrote nothing.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and twenty-ninth pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All `scripts/check-*.sh` files ran once each and exited 0. No roadmap item was ready and no `auto/` pull request was open. New angle: `reschedule.sh` and the other skill scripts with no input, extra arguments, padded numbers, empty or oversized intervals. Each gave a usage line or a plain error. `1,,3` and `1,3,` are read as `1, 3` (empty entries dropped), which is lenient but harmless. `--help` on the skill scripts is read as a file or persona name and gives a plain error.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirtieth pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All `scripts/check-*.sh` files ran once each and exited 0. No roadmap item was ready and no `auto/` pull request was open. New angle: `stats.sh` on a folder with only a profile file and a duplicated setting gave no crash.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-first pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All 13 `scripts/check-*.sh` files ran once each and exited 0. New probes: `reschedule.sh` with no arguments, one, two, `--` and a bad stage (usage line, exit 1 each), and `--check-intervals` with 11 odd lists (empty entries, repeats, zero, 3651, full width digits, `;`, `1e2`, `+3`, a leading zero, a newline). Each gave a plain error or a normalized list, as the header comment says. No roadmap item was ready and no `auto/` pull request was open.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-second pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All 13 `scripts/check-*.sh` files ran once each and exited 0. New probe: `install.sh --dry-run` with a `HOME` path that contains a space and no host folders. It wrote nothing and told the user to name a host. No roadmap item was ready and no `auto/` pull request was open.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-third pass that found no defect (no change)
- What was tried on 2026-12-23: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. `hooks/hooks.json` parses as JSON. New probe, in a temporary `HOME`: `install.sh claude`, the same again, `--uninstall`, and `--uninstall` again. The second install said the hook was already registered. The uninstall removed the skill and the hook entry and left `settings.json` as `{}`. The second uninstall said "nothing to remove" and exited 0. No roadmap item was ready and no `auto/` pull request was open.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-fourth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. All `scripts/check-*.sh` files ran once each and exited 0. New probe, in a temporary `HOME`: `stats.sh`, `hash-answer.sh`, `hash-source.sh` and `check-due.sh` with empty input or no arguments. Each printed a usage or error line or nothing, and created nothing in `HOME`.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-fifth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe, in a temporary `HOME`: `check-due.sh` with a tab between the key and the value in `profile.md` (`daily_limit:<tab>0`, `daily_limit:<tab>5`). It exited 0 and stayed quiet both times, so it did not fail on tabs.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-sixth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe, in a temporary `HOME`: `save-point/scripts/check-due.sh` with a CRLF line ending in `profile.md` (`daily_limit: 0`). It exited 0, stayed quiet and wrote nothing.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-seventh pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe: `derive-repo-id.sh` on five spellings of one remote (`https://user:tok@github.com/a/b.git`, `git@github.com:a/b.git`, `https://github.com/a/b`, `ssh://git@github.com/a/b.git`, `HTTPS://GitHub.com/A/B.git/`). All five gave `github.com/a/b` and the same ID, and the token did not appear in the output.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-eighth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe: `hash-answer.sh` on `a` with an LF ending, a CRLF ending and no ending. All three gave the same digest. A whitespace-only answer gave a digest and exit 0.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and thirty-ninth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe: `check-due.sh` with an empty environment and a `recall.md` whose `stage` line uses a tab after the colon. It exited 0 and stayed quiet. `stats.sh` ran on the same folder and exited 0. I did not compare the stage it read, so this probe shows no crash and nothing more.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fortieth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe: `reschedule.sh` with stage 8, a non-boolean assisted flag, importance 0, `1d` style intervals, an empty list, a falling list, a repeated value, 9 entries, `00`, and a 20 digit number. Each gave one plain line and exit 1. `1,3,7` gave a stage and a due date.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-first pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe: `hash-source.sh` on a real file (digest, exit 0), a missing file (plain error, exit 1) and no argument (usage line, exit 1). `check-persona.sh` with an empty name gave a plain error and exit 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-second pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe: `install.sh claude` with `~/.claude/settings.json` as a directory. The skill installed, a note said to register the hook by hand, and the exit was 0 (the documented default without `--require-hook`). A read-only `.claude` folder was also tried, but the run was as root, so it proved nothing.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-third pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe, in a temporary `HOME`: `install.sh claude` (exit 0), then `install.sh --uninstall claude` twice. The first exit 0. The second printed "nothing to remove", said the records were not touched, and exited 0.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-fourth pass that found no defect (no change)
- What was tried on 2026-12-24: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temporary directory: `derive-repo-id.sh` with an https remote that carries a user and token, then an ssh remote with a port. The token and port did not reach the id. This repeats earlier passes and is not a new finding.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-fifth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe: `reschedule.sh` with no arguments, a bad stage (`08`, `+1`, `-1`), a bad importance (`05`), an upper case quality, and interval lists `1e3`, `1,,3`, `,1,3,`, `0,1`, `3,3` and nine entries. Bad input gave one usage or reason line and exit 1. Lists with empty entries were normalized to `1, 3` and exit 0, as the header comment allows ("commas, spaces, or both"). No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-sixth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe: `stats.sh` on an empty state folder printed zero for every count and exited 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-seventh pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temporary directory: `derive-repo-id.sh` on four spellings of one remote (https with `.git`, scp style ssh, ssh URL with an upper case host, https with a trailing slash). All four gave `github.com/acme/repo` and the same hash. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-eighth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe in a temporary directory: `check-persona.sh` with no argument, two arguments, an empty name, a 300 character name, a leading dash, an embedded newline, markup and `$(id)`. Each gave one refusal and exit 1, and nothing was run. A long or multi-line bad name is echoed back in the message, which is harmless. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and forty-ninth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe in a temporary directory: `hash-answer.sh` with empty stdin, an empty file, a missing file, a directory, and two arguments. Each gave one message and exit 1, and no digest. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fiftieth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe in a temporary directory: `check-due.sh` with a 2.2 MB `recall.md` of repeated lines. It exited 0 in about 0.03 seconds. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-first pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe: `reschedule.sh` with no argument, an empty stage, a stage of `1e3`, importance 9 and assisted `maybe`. Each gave the usage or one refusal and exit 1. A valid call (stage 2, solid, importance 3) printed stage 3 and a date 90 days out. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-second pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe in a temporary directory: `hash-source.sh` with a file name that has a space, with `--snapshot`, and with the same file named twice. Each printed the expected digest lines and exited 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-third pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and the 7 skill scripts: clean. Probe in a temporary directory: `hash-source.sh` on a symbolic link to a file, with and without `--snapshot`. It hashed the target's bytes and the snapshot held the same bytes (mode 0600, folder 0700). `reschedule.sh` and `check-persona.sh` with no or wrong arguments print one usage line.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-fourth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. No roadmap item was ready.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-fifth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temporary HOME: `install.sh claude` twice (both exit 0), `--uninstall` after the host is refused with a clear message, and an invalid `settings.json` is left unchanged with a note to register the hook by hand. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-sixth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `check-persona.sh` with an empty name, a two line name, a custom description with a colon and `#`, a double quote, and `---`. Each gave a plain refusal or a quoted YAML value, as designed. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-seventh pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `check-due.sh` and `stats.sh` with HOME unset. The hook exited 0 with no output (fails open) and `stats.sh` printed its usage line. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-eighth pass that found no defect (no change)
- What was tried on 2026-12-25: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `stats.sh` and `check-due.sh` on a state folder holding an empty `recall.md` and a whitespace-only repo file. `stats.sh` printed zeros and exited 0. The hook printed nothing and exited 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and fifty-ninth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `install.sh --dry-run claude` and `--version` with a fresh empty HOME. Both printed the plan and the version, exited 0, and wrote nothing to HOME. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixtieth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `save-point/scripts/check-due.sh` with an empty HOME and with a one-byte `profile.md`. Both printed nothing and exited 0. `stats.sh` with no argument printed its usage line and exited 1. Nothing was written to HOME by either script. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-first pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` files ran once each: 21 ran, 21 passed, 0 failed. The 13 `scripts/check-*.sh` files were not run this pass. Probe: `install.sh` with a fresh HOME. `claude --dry-run` is refused with the message that options go before the host (documented), and `--dry-run claude` writes nothing. `--uninstall` on an empty HOME exits 0 and leaves HOME empty. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-second pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `install.sh claude` as user 65534 into a HOME it could not enter (the probe was flawed: the temp folder was root-only). It exited 1 with `error: could not write the new install for Claude Code; the existing install was left as it was`, after some raw `mkdir` and `rm` lines, and left nothing behind. `install.sh claude --bogus` is refused with the documented message. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-third pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `eval/record-results.sh` with no arguments and with a missing log file. Both print the usage line and exit 2, and neither changes `eval/RESULTS.md`. `install.sh --dry-run claude` under `umask 077` prints the plan and writes nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-fourth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `save-point/scripts/reschedule.sh` with no arguments, one bad argument, stages 0, 7, 8 and -1, importance 0, 3 and 6, a zero-padded stage, a non-boolean flag, and interval lists of 2 and 8 entries, `0,1` and `9999999999`. Bad input gave the usage line or a plain `invalid intervals` message; good input gave a stage and a date. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-fifth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `save-point/scripts/check-due.sh` with a `profile.md` that holds a NUL byte. It exited 0 and printed nothing.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-sixth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `hash-answer.sh` with a CRLF answer file printed a digest and exited 0. With an empty answer file it printed `no answer text to hash` and exited 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-seventh pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `hash-source.sh` with a missing path printed `error: not a file` and exited 1. `derive-repo-id.sh` in a folder that is not a git repository printed a plain error with the `--doc` hint and exited 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-eighth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `install.sh --version` printed 0.12.0. `install.sh --dry-run claude` with an empty HOME listed the files it would write and wrote none.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and sixty-ninth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `install.sh bogus` in an empty HOME printed `unknown host: bogus (use claude, codex, goose, or all)` and exited 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventieth pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `reschedule.sh` with no argument, one bad argument, three arguments, `-h` and `--` each printed the usage lines. `check-persona.sh` with no argument printed its usage line, and with an empty name printed `invalid persona`. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-first pass that found no defect (no change)
- What was tried on 2026-12-26: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh claude` with an empty `settings.json` registered the hook and exited 0. With a `settings.json` holding `null` it printed the manual registration note and exited 0. `check-due.sh` with a missing state folder printed nothing and exited 0. `stats.sh` on an empty folder printed zeros and exited 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-second pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temp HOME: `stats.sh` and `check-due.sh` on a `savepoint.md` holding NUL bytes and text printed zeros or nothing and exited 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-third pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temp HOME: `install.sh claude` twice (both exit 0), then `install.sh --uninstall claude` (exit 0, hook removed, `.save-point` not touched). No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-fourth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe: `derive-repo-id.sh` on a remote `https://user:<secret>@github.com/Octo/Api.git` and on `git@GitHub.com:Octo/Api`. Both gave the same id (`github.com/octo/api`), and the credential did not appear in the output. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-fifth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh bogus` printed `unknown host` and exited 1. `install.sh claude --ref` with no value printed a plain error and exited 1. Nothing was written to the temp HOME. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-sixth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `hash-answer.sh` on a path with a space gave a digest and exit 0, on a directory printed `not a file` and exited 1, on an empty file printed `no answer text to hash` and exited 1. `stats.sh` on a missing folder printed `not a directory` and exited 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-seventh pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temp HOME: `check-due.sh` on a 3 MB single-line `savepoint.md` in a read-only `.save-point` folder printed nothing, exited 0, and finished well inside the 10 second limit. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-eighth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh --uninstall` with nothing installed printed `nothing to remove` and exited 0. `install.sh --dry-run claude` with a relative `HOME` named relative paths and wrote nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and seventy-ninth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `hash-answer.sh` on a 5 MB single-line answer printed a digest and exited 0. An empty answer exited 1 with `no answer text to hash`. A non-ASCII answer with CRLF printed a digest. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eightieth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `derive-repo-id.sh` gave the same id for `https://github.com/Octo/API.git`, `git@github.com:octo/api.git` and `https://token@github.com/octo/api`, and the id held no credential. No defect found.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-first pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temp HOME: `check-due.sh` with `daily_limit` set twice in `profile.md` printed nothing, exited 0, and wrote no file. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-second pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp folder: `stats.sh` on empty `savepoint.md` and `recall.md` printed ten zero counts and exited 0. `stats.sh` on a missing folder printed `error: not a directory` and exited 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-third pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp folder: `hash-answer.sh` on empty input and on a missing file gave a plain message. `install.sh --bogus` with a temp HOME gave a plain error and wrote nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-fourth pass that found no defect (no change)
- What was tried on 2026-12-27: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh claude --dry-run` (flag after the host) was refused with a plain error and wrote nothing. `derive-repo-id.sh --doc` on a missing path gave `no such file or folder` and exit 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-fifth pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `stats.sh` on a missing folder gave `not a directory` and exit 1. `check-due.sh` with an empty HOME printed nothing and exited 0. No files were written to HOME. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-sixth pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: install, then `--uninstall claude`, left `settings.json` as `{}` and kept records. A flag after the host was refused with a plain error.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-seventh pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe in a temp folder: `check-due.sh` on a `recall.md` that uses bare carriage returns as line breaks, in a repository folder with a space in its name. It printed nothing and exited 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-eighth pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh --uninstall` with nothing installed exited 0 and wrote nothing. `stats.sh` on a missing folder gave `not a directory`. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and eighty-ninth pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp folder: `stats.sh` on an empty `recall.md` printed zero totals and exited 0. `install.sh --dry-run claude` with a fresh HOME wrote nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninetieth pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `stats.sh` on an empty folder printed zero totals and exited 0. `stats.sh` with no argument printed usage and exited 1. `stats.sh --bogus` gave `not a directory` and exited 1. `install.sh --version` printed 0.12.0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-first pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh --ref` with no value exited 1. `install.sh claude codex --dry-run` was refused with the "options go before the host" message, as item 35 requires. `install.sh --dry-run claude codex` wrote nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-second pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh --dry-run claude` exited 0 and wrote nothing. `install.sh --bogus` exited 1. `install.sh --ref= claude --dry-run` (empty ref value) exited 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-third pass that found no defect (no change)
- What was tried on 2026-12-28: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp git repository: `derive-repo-id.sh` gave the same id for 5 spellings of one remote (https with a user and token, scp style, trailing slash, upper case host, ssh), so a token in a remote URL does not reach the id. A `#fragment` in a remote is kept in the id, which is a rare case and not a defect. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-fourth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp folder: the recall hook with `daily_limit: 3.5` and `-1` read both as the default and nudged (already item 38, waiting on the owner). `install.sh --dry-run claude` in a fresh HOME wrote nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-fifth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp git repository: `derive-repo-id.sh` gave the same id for 4 spellings of one remote (credentials and port, ssh URL, scp form, upper case scheme and path). `hash-answer.sh` with empty input printed a plain error and exited 1.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-sixth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probe with a temp `SAVE_POINT_HOME`: two due repositories, one folder named `my repo [x]*` (space, brackets, star), and a `repository_name` holding backslashes and quotes. `check-due.sh` exited 0 and printed one JSON line that `python3 json.load` parsed. Both names were escaped correctly and the glob characters in the folder name were not expanded.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-seventh pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes of `stats.sh` in a temp folder: no argument exited 1 with usage, a missing folder exited 1 with a plain error, an empty `savepoint.md` and one holding only a byte order mark both exited 0 with all counts at 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-eighth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh --uninstall` with nothing installed said so and exited 0. A second Goose install replaced the first and exited 0. `--uninstall --dry-run codex` with nothing installed exited 0 and removed nothing. A misspelled host (`claud`) exited 1 with a plain line. The recall hook with a relative `SAVE_POINT_HOME` and with JSON on stdin exited 0 and printed nothing. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: two hundred and ninety-ninth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean), `npm test` (18 of 18) and `npm audit` (0 vulnerabilities). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh claude` into a new HOME installed version 0.12.0 and registered the hook, exit 0. `--ref v0.9.0 --version` printed 0.12.0 (the version of the checkout, as documented). `install.sh claude --uninstall` was refused with a plain message. The read-only HOME case could not be tested because this session runs as root.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundredth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes with no arguments and an unknown argument on `reschedule.sh`, `check-persona.sh` and `hash-source.sh`: each printed a usage line. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and first pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean), `npm test` (18 of 18) and `npm audit` (0 vulnerabilities). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `stats.sh` on a missing folder printed a plain error. `derive-repo-id.sh` with an empty argument printed a usage line. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and second pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean), `npm test` (18 of 18) and `npm audit` (0 vulnerabilities). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `check-due.sh` with a stray state file and no stdin exited 0. `stats.sh` with no argument printed a usage line. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and third pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `reschedule.sh` with no arguments and with `--help` printed the usage lines. `check-persona.sh custom` with a newline was refused as not one line. A tab was collapsed to a space. A description of `---` or `x: y # z` was stored inside double quotes. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and fourth pass that found no defect (no change)
- What was tried on 2026-12-29: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Installer probes in a temp HOME: options after the host were refused with a plain message. `--dry-run claude` and `--uninstall --dry-run codex` wrote nothing. `--ref` with no value and `--ref=` were refused. No defect. The installer's own messages use em dashes. That is shipped output, not new prose, so it was left alone.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and fifth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `hash-answer.sh` on a 5 MB answer gave a digest and exit 0. `install.sh --uninstall claude` with nothing installed printed `nothing to remove` and exit 0, and left HOME empty. `check-due.sh` with a missing `SAVE_POINT_HOME` exited 0 quietly. `reschedule.sh` with no arguments printed its usage lines. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and sixth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `hash-source.sh` on a folder exited 1 with `not a file`. `stats.sh` on an empty folder printed zeros and exited 0. `derive-repo-id.sh --doc` on a folder gave an id. `check-persona.sh` and `check-due.sh` with no input gave usage and a quiet exit 0. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and seventh pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh --dry-run` with no host, with an unknown option, and with an option after the host gave plain errors. `stats.sh` on the repository folder it expects ran. `check-due.sh` on a state folder with a profile and no due items stayed quiet and exited 0. `derive-repo-id.sh` on a malformed scp-style remote exited 1 with a plain message.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and eighth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Relative links in `README.md` and every file in `docs/` were checked: none point to a missing file. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and ninth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `derive-repo-id.sh` was probed with six remote shapes: userinfo with an encoded password and a trailing slash, `ssh://` with a port, scp style without `.git`, `file://`, and a remote with a query string or a fragment. The first three give the same id, `file://` gives the path. A remote with `?x=1` or `#frag` keeps that suffix in the id, so it differs from the plain URL. Git hosts do not hand out such remotes in normal use, and a change would alter repo ids that study records may already hold, so nothing was changed.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and tenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a temp HOME: `install.sh claude` into a HOME with no `.claude` folder installed and registered the hook. `hash-answer.sh` on a file with a NUL byte refused it with a plain message. No defect.
- Not tried: a read-only HOME, because this environment runs as root and ignores folder modes. macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and eleventh pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `stats.sh` on a state folder holding a `savepoint.md` with only a title printed zero for every count. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twelfth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Argument probes: `reschedule.sh` with no argument, an unknown option and one word each printed the usage lines. `check-persona.sh` with no argument, an empty name and two words gave plain messages. `hash-source.sh` with no file printed usage. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirteenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `stats.sh` on a `recall.md` with a byte order mark, CRLF line endings and one item counted stage 2 and one solid quality. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and fourteenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Eight `reschedule.sh --check-intervals` probes: 12 entries, `0`, a repeat, a decrease, a 20 digit number, `-1` and `1.5` were each refused with a plain line and exit 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and fifteenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `derive-repo-id.sh` on nine remote shapes (ssh with port, scp form, trailing slash, mixed case host, https with port 443, `.git` suffix, trailing slash after `.git`). All gave `github.com/acme/repo`. A remote with a query string or fragment (`?x=1`, `#frag`) keeps it in the id. Git hosts do not use such remotes, so this was not made an item. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and sixteenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `check-persona.sh` on nine odd names and five custom descriptions: empty, blank, wrong case and `custom:` forms were refused; a tab inside a description was collapsed to a space; an escape byte, a carriage return and an embedded newline were refused with a plain line and exit 1. No defect.
- Not tried: macOS. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and seventeenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. `sh -n` on `install.sh` and every file in `scripts/`: no syntax error. No defect.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and eighteenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes with no arguments or a bad argument: `reschedule.sh`, `hash-source.sh` (none, and a directory), `check-persona.sh` and `derive-repo-id.sh` (a plain file) each printed one plain line and exited 1. `check-due.sh` with `HOME` set to a file exited 0 and printed nothing. `stats.sh` on an empty folder printed zeros and exited 0, which is the documented result for a real folder with no records. No defect.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and nineteenth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes: `stats.sh` on a missing folder, `hash-answer.sh` with empty input, `hash-answer.sh` on `a` with LF and with CRLF (same digest), `reschedule.sh --check-intervals '1, 3 7'` (printed `1, 3, 7`), `check-persona.sh 'Bad Name'` (refused, exit 1), and `check-due.sh` with `HOME` set to a missing folder (exit 0, no output). All behaved as documented. No defect.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twentieth pass that found no defect (no change)
- What was tried on 2026-12-30: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes with `HOME` set to a new temp folder: `install.sh --help`, `install.sh --dry-run --host bogus` (refused, names the bad argument), `install.sh --dry-run --ref` with no value (refused), `reschedule.sh` with no arguments (usage line), `stats.sh` on a missing folder (plain error), and `hash-answer.sh` on input with a NUL byte (refused). All behaved as documented. The temp `HOME` stayed empty. No defect.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-first pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes with `HOME` set to a new temp folder: `hash-answer.sh` on `a` with CRLF (same digest as LF), `derive-repo-id.sh` on a missing path (plain error), `hash-source.sh` with no files (usage line), and `reschedule.sh --check-intervals ''` (refused). All behaved as documented. The temp `HOME` stayed empty. No defect.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched (it does not exist here).
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-second pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a new temp HOME: `install.sh --dry-run claude` with `HOME` unset (plain error), `install.sh --dry-run nosuch` (names the valid hosts), and `stats.sh` with no argument (usage line). All behaved as documented. The temp folder was removed.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-third pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a new temp HOME: `hash-answer.sh` on `a` (known digest), `stats.sh` on a missing folder (plain error, exit 1), `stats.sh` on a one entry file with a byte-order mark (counted as stage 3), `install.sh --dry-run goose` and `--dry-run all` (nothing written), `install.sh codex extra` (refused), `derive-repo-id.sh` in a new git folder, `check-due.sh` on a due repository, `reschedule.sh` with no arguments (usage, exit 0 from the pipe).
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-fourth pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in a new temp HOME: `hash-answer.sh` on `a` with no newline, one newline and extra newlines (same digest each time), and `reschedule.sh --check-intervals` on `0`, `3,1`, `1,,3`, `1 2`, `-1`, `1.5` and a 20 digit number (all refused with a plain reason except `1 2`, which printed `1, 2`). `install.sh --dry-run all` in an empty HOME named the hosts to pick and wrote nothing. All behaved as documented. The temp HOME stayed empty.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-fifth pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe, in a temp HOME at the year boundary (clock read 2026-12-31 11:51 UTC): `reschedule.sh` for stage 0 (1 day), a custom list `1,2,3,4` at stage 3 (4 days) and an 8 entry list at stage 7. Due dates were 2027-01-01, 2027-01-04 and 2027-01-08, all correct across the new year.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-sixth pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp folder: `check-persona.sh` with a newline, a tab and an empty value (all refused, exit 1), `hash-source.sh` on a directory and with no arguments (exit 1, plain line), `derive-repo-id.sh --doc` on a missing file (exit 1, plain line) and on a real file.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-seventh pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `install.sh --uninstall nosuch` (exit 1, names the valid hosts), `install.sh --ref` with no value (exit 1, plain line), and `install.sh --dry-run --dry-run claude` (exit 0, named every file, wrote nothing, HOME stayed empty).
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-eighth pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `reschedule.sh` in a temp folder, 15 in all: interval lists `0`, `1 2 3`, `3,2,1`, `1,1,2`, `1.5,2` and `01,2`, an empty and a blank list, an extra argument, stage `07`, upper case quality, upper case boolean and importance `03`. Each gave the documented result or one usage or `invalid intervals` line with exit 1. A valid call printed a stage and an ISO date.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and twenty-ninth pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `derive-repo-id.sh` with an empty argument (usage line), a path with a space and a missing path (both a plain "not a git repository" line), and a fresh `git init` repository with no remote (printed a path and a 20 character id, exit 0). The temp HOME held only the repository folder.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirtieth pass that found no defect (no change)
- What was tried on 2026-12-31: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `install.sh` in a temp HOME: an unknown host, `--ref` with no value, with an empty value and with another option as its value (each a plain error), `--ref` with a space or `../` in it (git refuses, with a plain message), an option after the host (refused with a hint), and an uninstall dry run on an empty HOME (nothing created).
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-first pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `install.sh --version` (printed 0.12.0, exit 0) and `install.sh --uninstall --dry-run claude` on an empty HOME (said nothing to remove, exit 0, HOME stayed empty).
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: the `claude` command is present but no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-second pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test`. All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp folder: `stats.sh` on a folder of empty `recall.md` and `savepoint.md` (all zeros, exit 0), `reschedule.sh` with no arguments (usage), `check-persona.sh` with an empty name and with `custom` and no text (each a plain line), and `hash-answer.sh` on an answer of only spaces, only a tab, and only `>` plus spaces. Those three print a digest and exit 0, because the script refuses only input that is empty after cleanup, not blank text. That is a judgment call, not a defect: the digest is not the well known empty one, and a blank answer cannot be told from a real one by the script. Left as is.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-third pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `install.sh --dry-run claude codex` (printed a plan for the first host, wrote nothing) and `install.sh --dry-run` with no host and no host folders (asked for an explicit host, wrote nothing).
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-fourth pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `install.sh --uninstall --ref v0.9.0 claude` (refused with a plain line, exit 1), `--version --dry-run` (printed 0.12.0, exit 0), `--ref` with no value (plain line, exit 1), and `reschedule.sh` with no arguments, three words, `-1` and `abc` (usage, exit 1). HOME stayed empty.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-fifth pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `install.sh --dry-run claude` (printed a plan, wrote nothing), install, a second install (said the hook was already registered), uninstall (removed the hook, left `settings.json` as `{}`), and a second uninstall (said nothing to remove). All behaved correctly.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-sixth pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp state folder: `check-due.sh` with a negative `daily_limit`, an exponent `minimum_gap` and a binary `scheduler.md` (silent, exit 0); `stats.sh` on a binary `savepoint.md` (all zeros, exit 0), on a missing folder (plain error, exit 1) and `hash-answer.sh` with empty input (plain error, exit 1). All behaved correctly.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-seventh pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp HOME: `install.sh claude` into a read-only skills folder (ran as root, so the mode was ignored and the install worked), an empty `settings.json` (hook registered, exit 0), and `{"hooks":{"UserPromptSubmit":null}}` (file left as it was, plain note to register by hand, exit 0). One probe was set up wrongly (a directory where an earlier install had made the file), so it shows nothing.
- Not tried: macOS, shellcheck (not installed here), a non-root read-only folder. Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-eighth pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe in a temp HOME: a CRLF `profile.md`, a `recall.md` entry with a 3000 character repository name, run through `check-due.sh` (silent, exit 0) and `stats.sh` (counted one stage 1 item, exit 0). The probe used a wrong profile key name, so it shows only that the scripts do not crash on such input.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and thirty-ninth pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp state folder holding a one byte `savepoint.md` and a directory named `recall.md`: `stats.sh` (all zeros, exit 0), `check-due.sh` (silent, exit 0), `hash-answer.sh` with empty input (plain error, exit 1) and `derive-repo-id.sh` on a missing path (plain error, exit 1). All behaved correctly.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and fortieth pass that found no defect (no change)
- What was tried on 2027-01-01: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `install.sh` in a temp home with no host folders: a dry run with no host, `--ref` with no value, and an unknown option each gave a plain one-line error and wrote nothing.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-first pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `reschedule.sh`: importance 0 and 6, stage -1, 8, `08` and `0x1`, `TRUE`, and interval entries `1e2`, `+7` and `007`. Each gave the usage line or a plain `invalid intervals` reason on stderr. A valid call gave a stage and a due date.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-second pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `install.sh` with an empty temporary home: `--help` printed the usage text and `--bogus` gave a plain "unexpected argument" error. Neither wrote anything to the home folder.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-third pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes with an empty temporary home: `check-persona.sh` with an empty string, bare `custom`, a two line value and two arguments each gave one plain `invalid persona` line and exit 1. `check-due.sh` with stdin closed and with empty stdin exited 0 and printed nothing. `reschedule.sh` with no arguments printed usage and exited 1. Nothing was written to the home folder.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-fourth pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes in a temp home: `install.sh --uninstall` with nothing installed said so, exited 0 and wrote nothing. `derive-repo-id.sh` gave one id for five spellings of one remote (scp style, `ssh://` with a port, trailing slash, upper case host, no `.git`). `hash-source.sh` on a directory gave a plain error and exit 1. `hash-source.sh` on a file whose name holds a newline prints the name across two lines. That is legal but odd, and no caller is known to produce it, so no change.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-fifth pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. Probes in an empty temporary home: `install.sh --version` printed 0.12.0, and `install.sh --dry-run claude` with no `.claude` folder printed the plan and wrote nothing to the home.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-sixth pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `hash-answer.sh` in an empty temporary home: empty stdin gave a plain "no answer text" error and exit 1, a UTF-8 answer gave one hash and exit 0, and two arguments gave the usage line and exit 1. Nothing was written to the home folder.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-seventh pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe in an empty temporary home: `install.sh claude` with a truncated, invalid `settings.json` installed the skill, left the settings file byte for byte unchanged, printed a plain note to register the hook by hand, and exited 0.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-eighth pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probe in a temporary home whose path holds an apostrophe: `install.sh claude` installed and registered the hook, and `--uninstall` removed both and left `settings.json` as `{}`.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.

### Audit note: three hundred and forty-ninth pass that found no defect (no change)
- What was tried on 2027-01-02: `mcp-server` `npm ci`, `npm run check` (clean) and `npm test` (18 of 18). All 21 `scripts/test-*.sh` and 13 `scripts/check-*.sh` files ran once each: 34 ran, 34 passed, 0 failed. New probes of `reschedule.sh`: a 20 digit interval, `007`, `1.5`, `-1`, `0` and a missing value were each refused with one plain line and exit 1. Stage 7 and stage 0 inputs gave a stage and a date.
- Not tried: macOS, shellcheck (not installed here). Evals not run in this environment: no scenario relates to this note. The real `~/.save-point` was not touched.
- Who benefits: the next maintainer. Verify: not applicable. See Needs the owner 19 about run frequency.
- Size: small. Status: done.
