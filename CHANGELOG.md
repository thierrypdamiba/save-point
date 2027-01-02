# Changelog

Newest first. This file follows the idea of Keep a Changelog. Anything on `dev` and not yet on `main` is under Unreleased.

## Unreleased

### Changed
- Roadmap item 258: a three hundred and forty-fourth audit pass found no defect. Docs only.
- Roadmap item 257: a three hundred and forty-third audit pass found no defect. Docs only.
- Roadmap item 256: a three hundred and thirty-fourth audit pass found no defect. Docs only.
- Roadmap item 255: `reschedule.sh` now refuses an interval list with an empty entry (`1,,2`, `1,2,`, `,1,2`). Before, it dropped the empty entry and used the rest, which SKILL.md says never to do. Valid lists give the same output. 5 new bad lists in `scripts/test-reschedule.sh`.
- Roadmap item 254: a two hundred and eightieth audit pass found no defect. Docs only.
- Roadmap item 253: a two hundred and fifty-third audit pass found no defect. Docs only.
- Roadmap item 252: a two hundred and fifty-first audit pass found no defect. Docs only.
- Roadmap item 251: a two hundred and forty-eighth audit pass found no defect. Docs only.
- Roadmap item 250: a two hundred and fortieth audit pass found no defect. Docs only.
- Roadmap item 249: a two hundred and twenty-sixth audit pass found no defect. Docs only.
- Roadmap item 248: a two hundred and twentieth audit pass found no defect. Docs only.
- Roadmap item 247: a two hundred and fourth audit pass found no defect. Docs only.
- Roadmap item 246: `stats.sh` now reads `savepoint.md` and `recall.md` files that start with a byte-order mark. Before, the first entry was left out of the HUD totals. Files without a mark give the same output. 1 new check group in `scripts/test-stats.sh`.
- Roadmap item 245: a one hundred and eighty-seventh audit pass found no defect. Docs only.
- Roadmap item 244: the recall hook exits 0 and stays quiet when a `recall.md` or `profile.md` cannot be read. Before, it exited 2, which blocks the prompt.
- Roadmap item 243: a one hundred and eighty-fourth audit pass found no defect. Docs only.
- Roadmap item 242: a one hundred and eightieth audit pass found no defect. Docs only.
- Roadmap item 241: a one hundred and seventy-eighth audit pass found no defect. Docs only.
- Roadmap item 240: a one hundred and seventy-sixth audit pass found no defect. Docs only.
- Roadmap item 239: a one hundred and fifty-fifth audit pass found no defect. Docs only.
- Roadmap item 238: `docs/security-and-privacy.md` says the installer rewrites `settings.json` with 2 space indents, and a new installer check shows a compact file keeps its content. Docs and tests only.
- Roadmap item 237: a one hundred and fiftieth audit pass found no defect. Docs only.
- Roadmap item 236: a one hundred and forty-eighth audit pass found no defect. Docs only.
- Roadmap item 235: a one hundred and forty-seventh audit pass found no defect. Docs only.
- Roadmap item 234: a new MCP server test starts the real process and checks that it answers `initialize` and `list_skills` over stdio. Tests only. No server code changed.
- Roadmap item 233: a one hundred and forty-fourth audit pass found no defect. Docs only.
- Roadmap item 232: a one hundred and forty-third audit pass found no defect. Docs only.
- Roadmap item 231: a one hundred and forty-second audit pass found no defect. Docs only.
- Roadmap item 230: `./install.sh --uninstall --dry-run` now lists what a removal would delete and changes nothing. Before, it was refused. Install and plain uninstall behave the same. 13 new checks replace 1 old one in `scripts/test-install.sh` (201 total).
- Roadmap item 229: `install.sh` now edits a `settings.json` that starts with a byte-order mark, and keeps the mark. Before, it left the file alone and asked you to add the recall hook by hand. Files without a mark behave the same. 8 new checks in `scripts/test-install.sh` (189 total).
- Roadmap item 228: a one hundred and thirty-seventh audit pass found no defect. Docs only.
- Roadmap item 227: a one hundred and thirty-sixth audit pass found no defect. Docs only.
- Roadmap item 226: a one hundred and thirty-fifth audit pass found no defect. Docs only.
- Roadmap item 225: a one hundred and thirty-third audit pass found no defect. Docs only.
- Roadmap item 224: a one hundred and thirty-first audit pass found no defect. Docs only.
- Roadmap item 223: a one hundred and twenty-ninth audit pass found no defect. Docs only.
- Roadmap item 222: a one hundred and twenty-fourth audit pass found no defect. Docs only.
- Roadmap item 221: a one hundred and thirteenth audit pass found no defect. Docs only.
- Roadmap item 219: `scripts/check-agent-manifest.sh` checks `save-point/agents/openai.yaml`, the file Codex reads. CI fails if the file is missing, uses a tab indent, lacks `interface:`, has an empty field, or its prompt does not name `$save-point`. No shipped file changed. CI and tests only.
- Roadmap item 217: a one hundred and tenth audit pass found no defect. Docs only.
- Roadmap item 216: the recall hook now reads a space or tab before the colon in `profile.md` and `scheduler.md` (`daily_limit : 0`). Before, such an opt-out was ignored and the hook still nudged. Ordinary files behave the same. 5 new checks in `scripts/test-reschedule.sh`.
- Roadmap item 215: a one hundred and ninth audit pass found no defect. Docs only.
- Roadmap item 200: a ninety-fourth audit pass found no defect. Docs only.
- Roadmap item 96: s22 was rerun three times, 3 of 3 passed. Docs only.
- Roadmap item 182: a seventy-sixth audit pass found no defect. Docs only.
- Roadmap item 178: a seventy-second audit pass found no defect. Docs only.
- Roadmap item 177: a seventy-first audit pass found no defect. Docs only.
- Roadmap item 175: moved the 64 audit notes that found no defect from `ROADMAP.md` into `docs/audit-log.md`. The roadmap went from 170 KB to 110 KB. No item text was edited. Docs only.
- Roadmap item 176: a seventieth audit pass found no defect. Docs only.
- Roadmap item 172: a sixty-seventh audit pass found no defect. Docs only.
- Roadmap item 169: the recall hook no longer cleans repository names it will not show. With 500 due repositories the hook took 2.2 s instead of 4.4 s on the test machine. The nudge text is unchanged. 1 new check in `scripts/test-reschedule.sh`.
- Roadmap item 167: a sixty-third audit pass found no defect. Docs only.
- Roadmap item 165: a sixty-first audit pass found no defect. Docs only.
- Roadmap item 164: a sixtieth audit pass found no defect. Docs only.
- Roadmap item 163: a fifty-ninth audit pass found no defect. Docs only.
- Roadmap item 160: two test scripts no longer use GNU-only `sed -i`, so they can run on macOS. `scripts/check-test-sed.sh` fails CI if one comes back. Tests and CI only, no shipped script changed.
- Roadmap item 161: a fifty-seventh audit pass found no defect. Docs only.
- Roadmap item 159: a fifty-sixth audit pass found no defect. Docs only.
- Roadmap item 157: a fifty-fourth audit pass found no defect. Docs only.
- Roadmap item 155: a new MCP server test shows that symbolic links inside the skill folder, to a file or a folder outside it, are not listed or read. No source changed. Test only.
- Roadmap item 151: a forty-ninth audit pass found no defect. Docs only.
- The README eval paragraph now reports the s20 to s22 runs (1 of 3, 3 of 3, 2 of 3, 2 of 3) that it left out. `scripts/check-eval-claims.sh` fails CI when a scenario that failed in a recorded run is not named in the README. Docs and CI only. Roadmap item 147. 3 new checks in `scripts/test-check-eval-claims.sh` (9 total).
- `hash-answer.sh` now accepts one leading `--` before the file name, as `hash-source.sh` and `derive-repo-id.sh` do. Before, `hash-answer.sh -- file` printed the usage line. Digests are unchanged. Roadmap item 145. 1 new check group in `scripts/test-hash-answer.sh` (30 total).
- `hash-source.sh --snapshot <path>` now says `error: snapshot path is not a folder: <path>` and exits 1 when the path is a file. Before, it printed a raw `mkdir` error. Digests and snapshots for a good folder are unchanged. Roadmap item 144. 1 new check group in `scripts/test-hash-source.sh`.
- Roadmap item 143: a forty-fourth audit pass found no defect. Docs only.
- Roadmap item 142: a forty-third audit pass found no defect. Docs only.
- Roadmap item 140: a forty-first audit pass found no defect. Docs only.
- Roadmap item 136: a thirty-seventh audit pass found no defect. Docs only.
- Roadmap item 134: a thirty-fifth audit pass found no defect. Docs only.
- Roadmap item 133: a thirty-fourth audit pass found no defect. Docs only.
- Roadmap item 132: a thirty-third audit pass found no defect. Docs only.
- `scripts/check-digest.sh` fails CI when `DEV-DIGEST.md` is over 59 lines, the limit AGENTS.md sets. The digest was 60 lines and is now 58. Maintainer tooling only (roadmap 131).
- `.claude-plugin/plugin.json` now names `license` (MIT), `repository` and `homepage`. License scanners and plugin reviewers read these fields. `scripts/check-plugin.sh` fails CI when one is missing, or when the license or repository differs from `mcp-server/package.json` (roadmap 130). No skill behavior changed.
- `docs/teams.md` now states the context cost of `SKILL.md` (about 40 KB, roughly 10,000 tokens, an estimate). `scripts/check-skill-size.sh` prints the size and CI fails if the file passes 45000 bytes. No skill file changed. Roadmap item 129. 7 checks in `scripts/test-check-skill-size.sh`.
- CI jobs now have a timeout (15 minutes for `mcp-server` on Node 20, 20 for the main job). `scripts/check-workflow-permissions.sh` fails when a job has none. CI only, no skill script changed. Roadmap item 127. 9 checks in `scripts/test-check-workflow-permissions.sh`.
- Roadmap item 128: a thirty-second audit pass found no defect. Docs only.
- Roadmap item 122: a twenty-seventh audit pass found no defect. Docs only.
- `eval/elapse-days.sh` with no arguments now prints one usage line and exits 1. Before, it printed a shell error and exited 2. Test helper only (roadmap 121). Evals not run in this environment.
- `mcp-server/package-lock.json` now holds `cross-spawn` 7.1.2 (was 7.0.6), which clears a critical `npm audit` finding. The package is only reached through a dev dependency used by tests, and `npm audit --omit=dev` was already clean. Roadmap item 120. No source change.
- `hash-answer.sh` now removes its temp file when it gets HUP, INT or TERM. Before, an answer read from stdin stayed in `$TMPDIR` (mode 0600) after a terminate signal. `docs/security-and-privacy.md` no longer says the script writes nothing: it states the temp file. Digests are unchanged. Roadmap item 117. 2 new checks in `scripts/test-hash-answer.sh` (29 total); the signal check fails on the old script.
- `hash-source.sh` now accepts `--` before the file names, so a file whose name starts with a dash can be hashed with `hash-source.sh -- -f.md`. Before, it said `not a file: --`. Output for ordinary calls is unchanged. New case group in `scripts/test-hash-source.sh`.
- `eval/RESULTS.md` has a new row: s20, s21 and s22 on 2026-12-03, 2 of 3. s21 failed because the model refused the sandbox repository under a personal rule on the machine that ran it, not because of a SKILL.md rule. `eval/README.md` now warns that eval sessions read the user's own settings. Docs and results only. Roadmap item 113.
- `docs/quickstart.md` and `docs/teams.md` now say that a plugin install is removed with `/plugin uninstall save-point`, since `./install.sh --uninstall` does not remove it. CI checks that both pages and the README name the command. Roadmap item 110. Docs and CI only.
- `./install.sh --ref` now refuses a value that starts with a dash, for example `--ref --dry-run claude` where the tag was left out. It prints `--ref needs a tag or branch name` and exits 1 before any clone or write. Before, the flag was read as the ref and a network clone failed with a git error. Real tags and branches work as before. 16 new installer checks (181 total).
- The MCP server now stops at start, with one plain line, when `SKILL.md` is a symbolic link. The catalog serves regular files only and skips links, so before this the server started and then answered every client request with an error. A skill folder that is itself a link still works. Roadmap item 103. 2 new tests in `mcp-server/test/startup.test.ts`, the first of which fails on the old `index.ts`.
- `scripts/check-links.sh` now also checks `#anchor` parts of Markdown links against the headings of the target file (GitHub's slug rule), including links to a heading in the same file. Before, a renamed heading broke a link with no warning. CI and tests only. No skill script changed.
- `hash-answer.sh` now refuses an answer that holds a NUL byte: exit 1, one stderr line, no digest. Before, the shell dropped the byte and the digest did not match the bytes given. Digests of text answers are unchanged. Roadmap item 100. Evals not run in this environment.
- `docs/state-formats.md` now says what goes into a repository ID, including that a local-only repository is keyed by path, so a git worktree or second clone has its own history. `scripts/test-repo-id.sh` pins this. Roadmap item 98. No script changed.
- `eval/run.sh` now checks the real state folder (`$SAVE_POINT_HOME` or `~/.save-point`) before and after a run and exits 3 with a message if it changed. Before, a model that ignored the sandbox path and wrote to a person's real records was not noticed. Runs that leave it alone behave as before. Roadmap item 91. 8 new checks in `scripts/test-eval-run-args.sh` (19 total), 5 of which fail on the old script.
- The recall hook (`check-due.sh`) now skips the `date` and `sed` calls for a repository that is not due, so it costs less on every prompt when many repositories exist. 100 repositories took 0.64 s and now take 0.23 s (one run, one machine). The nudge text and every quiet rule are unchanged, and the output matched the old script on a 9 repository fixture. `docs/security-and-privacy.md` states the cost. Roadmap item 88. 2 new cases in `scripts/test-reschedule.sh`, one with a stub `date` that counts calls.
- The recall hook (`check-due.sh`) now reads a frontmatter fence with trailing spaces or tabs. Before, `--- ` hid every setting in `profile.md` or `scheduler.md`, so a `manual_only` or `daily_limit: 0` opt-out was ignored and the hook still nudged. Fences without trailing space behave as before. Roadmap item 86.
- `hash-answer.sh` now refuses an answer with no text (empty input, only newlines or `>` markers): exit 1, one stderr line, no digest. Before, it printed the digest of the empty string and exited 0, so a failed read upstream could store that digest as if it were an answer. Digests of real answers are unchanged. Roadmap item 85. 4 new checks in `scripts/test-hash-answer.sh`.
- Both issue templates, `CONTRIBUTING.md` and `docs/security-and-privacy.md` now warn that issues are public and say what to remove before pasting a transcript or state file. A security problem goes through `SECURITY.md`. `scripts/check-contributing.sh` fails if the notice is missing from `CONTRIBUTING.md` or a template. Roadmap item 83. Docs and CI check only. 10 checks in `scripts/test-check-contributing.sh`.
- `eval/run.sh` now checks every scenario name before the first model call. An unknown name or option stops the run with exit 2 and a usage line, and `--help` prints usage without needing `claude`. Valid runs are unchanged. Before, `./run.sh s01 s02 typo` ran two model sessions first. Roadmap item 82. 11 checks in the new `scripts/test-eval-run-args.sh`, run in CI.
- `DEV-DIGEST.md` rewritten as a grouped summary under 60 lines, decisions first, every behavior change named by roadmap number. Roadmap item 81 done. Docs only.
- Roadmap item 81 added: the owner digest has grown too long to read in two minutes. Docs only.
- Roadmap item 80: a fifth audit pass found no defect. Docs only.
- README install section now says that more than one host can be named, with an example. Docs only.
- `./install.sh` now takes more than one host, for example `./install.sh claude codex`. It works for install, `--uninstall` and `--dry-run`. Any name that is not a host stops the run before anything is written, and an option after a host (`claude --dry-run`) is still refused. With no host it installs for every host it finds, as before. Single-host output is unchanged. Before, `claude codex` was refused with `unexpected argument`. 15 new checks in `scripts/test-install.sh` (165 total), documented in `docs/quickstart.md`, `docs/teams.md` and `--help`.
- `eval/RESULTS.md` now has a row for scenario 16 (`s16-interruptions-off`): 1 of 1 passed on the default model, 2026-11-29. The raw log is in `eval/results/`. The README no longer says the run is missing. Docs and evidence only.

### Fixed
- `derive-repo-id.sh` now drops credentials in full when a remote URL has an unencoded `@` in the password. Before, `https://user:p@ss@host/o/r` gave `ss@host/o/r`, which is a different repository ID and keeps part of the password in the stored identity string. SKILL.md already says to drop credentials. Ordinary URLs give the same ID (roadmap item 247).
- `derive-repo-id.sh` now accepts a file, folder or repository path that starts with a dash. Before, `--doc -note.md` printed `dirname: invalid option` and gave no id. Ordinary paths give the same id. Roadmap item 112. 3 new cases in `scripts/test-repo-id.sh`, the first of which fails on the old script.
- `eval/record-results.sh` no longer overwrites the raw log of an earlier run. A second run with the same date, model and commit is saved with a `-2`, `-3` suffix, so each row in `eval/RESULTS.md` keeps its own log (roadmap item 97). Existing log names do not change.
- `hash-answer.sh` and `check-due.sh` no longer give sed an escape that only GNU sed reads. BSD sed on macOS does not read `\r` in a pattern, and reads `\t` inside `[...]` as a backslash or the letter t. The answer digest could differ there for an answer ending in r, and the recall nudge could cut the last letter t from a repository name. Output on Linux is unchanged. Not run on macOS: no BSD sed was available. A new CI check, `scripts/check-sed-escapes.sh`, fails if a shipped script uses such an escape again. 25 checks in `scripts/test-check-sed-escapes.sh`.

### Added
- Three eval scenarios: `s20-settings-no-leak`, `s21-start-diff` and `s22-persistence-unavailable`, with asserts. They cover `/save-point settings` never showing saved answers, `start --diff` quizzing on the change, and an unwritable state folder. One recorded run gave 1 of 3 passed (see `eval/RESULTS.md`), so s20 and s21 are not yet stable. Nothing you run changed.
- Eval scenario `s21-start-diff` no longer asks for the committed change in the user turn, so it depends on the `--diff` rule. Before, it passed with the rule deleted. Now it passes with the rule (2 of 2 runs) and fails without it (0 of 1). Removal checks for s20 and s22 also failed without their rules (1 run each). Test scenario only.
- `./install.sh --require-hook` exits 1 if the recall hook could not be registered, and sends the note to stderr. The skill is still installed and the settings file is left as it was. Without the flag nothing changes: the note is on stdout and the exit status is 0. It is refused with `--uninstall`. Documented in `docs/teams.md`, `docs/quickstart.md` and `--help`. 19 new checks in `scripts/test-install.sh` (150 total).

### Docs
- Roadmap item 114 added: a twenty-third audit pass (persona, interval and installer inputs, hook over CRLF state) found no defect. Nothing you run changed.
- Roadmap item 96 eval note: a rerun of `s20`, `s21` and `s22` on 2026-12-03 passed 4 of 4 runs (s22 twice), so the earlier single failures did not reproduce. Evidence note only. Nothing you run changed.
- Roadmap item 106 added: an eighteenth audit pass (installer over odd settings files and a symlinked skill folder, script names in the docs) found no defect. Nothing you run changed.
- `docs/maintenance.md` now has a 10 step release checklist for the owner (promote, version, changelog heading, tag, release notes, pin check, merge back) and names the 0.12.0 versus v0.9.0 gap. Nothing you run changed. Roadmap item 94.
- Roadmap item 78 added: a fourth audit pass (scheduling, hashing, stats and due-check scripts with odd input) found no defect. Nothing you run changed.
- Roadmap item 77 added: a third audit pass (repeated host names in the installer, the persona script with odd input) found no defect. Nothing you run changed.
- Roadmap items 72 and 74 closed. `/save-point settings` only prints the profile, so no eval scenario will be added for it. The other user controls have scenarios. Nothing you run changed.
- Roadmap items 71 and 72 added by a fresh audit: record eval scenario s16 in `eval/RESULTS.md`, and add eval scenarios for `flow`, `resume`, `settings`, `repetition` and snooze. Nothing you run changed.
- `CONTRIBUTING.md` now says to read `AGENTS.md`, branch from `dev` and open pull requests against `dev`, and it lists every test script. A new CI check, `scripts/check-contributing.sh`, fails if the file loses the `AGENTS.md` or `dev` text or omits any `scripts/test-*.sh`. 7 checks in `scripts/test-check-contributing.sh`. Nothing you run changed.

### Tests
- Four more runs of `s21-start-diff` alone on the default model: 4 of 4 passed. The earlier blocker failure did not reproduce. Evidence only, no scenario or skill rule changed. Roadmap item 96.
- Two more recorded eval runs of `s20` to `s22` on the default model: 3 of 3, then 2 of 3. In the second, `s21-start-diff` failed because the first reply reported a blocker and no question was asked. The cause is not found yet, so `s21` is still not stable. Evidence only, no scenario or skill rule changed. Roadmap item 96, and item 97 added for a log overwrite found while recording.
- `scripts/test-reschedule.sh` now checks `reschedule.sh` on 1600 inputs against a separate model of the SKILL.md scheduling rules. All matched. No script changed. Roadmap item 90.
- New eval scenario `s19-snooze-later`: after a day passes, choosing "Later" on a due question sets `snoozed_until` to about four hours ahead, records no failed attempt, leaves the stage at 0, and leaves the profile and repository untouched. One run passed, 1 of 1, on the default model, and is recorded in `eval/RESULTS.md`. No default behavior changed.
- Two new eval scenarios. `s17-flow-resume`: `flow 4h` records `flow_until` about four hours ahead and `resume` clears it, with the scheduler count, the profile and the repository untouched. `s18-repetition-intensive`: `repetition intensive` stores `intensive_30d` and `repetition adaptive` restores `adaptive`, with every other profile setting untouched. Both passed once, 2 of 2, on the default model, and are recorded in `eval/RESULTS.md`. No default behavior changed. `settings` and snooze still have no scenario.
- New eval scenario `s16-interruptions-off`: `interruptions off` stores `manual_only` and `interruptions on` restores `natural_boundaries`, and nothing else in the profile changes. One run passed, 1 of 1, on the default model. No default behavior changed.

### Security
- CI now declares `permissions: contents: read` for the workflow. Before, the job token got the repository default. A new check, `scripts/check-workflow-permissions.sh`, fails CI if a workflow loses the block or grants a write scope. 7 checks in `scripts/test-check-workflow-permissions.sh`. Nothing you run changed.

### Docs
- ROADMAP.md: new item 68. `CONTRIBUTING.md` does not mention the `dev` branch or `AGENTS.md`, and lists only some of the test scripts. No code changed. A probe of `check-due.sh` with odd values (`1.5h`, `+2`, a bad day, a bad month) found no defect.
- ROADMAP.md: new items 64 (`install.sh --version`) and 65 (MCP skill digests hash decoded text, not file bytes), and a new question for the owner, item 12 (Dependabot, CODEOWNERS, branch protection). No code changed.

### Added
- `./install.sh --version` prints the version of the checkout and exits 0. It needs no `HOME` and writes nothing. Before, it was refused as an unknown host. Nothing else about the installer changed. 7 new checks in `scripts/test-install.sh` (131 total).
- CI now reads the plugin install files as a whole (`scripts/check-plugin.sh`, tested by `scripts/test-check-plugin.sh`): the three JSON files are valid, the skills path holds a `SKILL.md`, the hook script exists and is executable, and the names match. CI and tests only. No file you run changed.

### Fixed
- The MCP server now hashes each skill file's raw bytes. Before, it hashed the file after decoding it as text, so a file with a byte that is not valid UTF-8 got a digest that did not match `sha256sum`. Every file in the skill today is plain text, so published digests are unchanged. New test in `mcp-server/test/catalog.test.ts`.
- `hash-source.sh --snapshot <dir>` now sets mode 0700 only on a folder it creates. Before, it also changed the mode of a folder that already existed, so `--snapshot .` made the current folder private to its owner. A new snapshot folder is still 0700 and copies are still 0600. New check in `scripts/test-hash-source.sh` (12 check groups).
- The recall hook now reads `flow_until`, `last_prompt_at` and `next_due_at` only in the form the skill writes, `YYYY-MM-DDTHH:MM:SSZ`. Before, GNU `date` also read words and loose numbers, so `flow_until: tomorrow` silenced the hook and `next_due_at: yesterday` made a repository due. Any other value now reads as unset. Valid timestamps give the same output. 15 new checks in `scripts/test-reschedule.sh`.
- `hash-source.sh` now checks that each file is readable before it prints or copies anything. A file that cannot be read gives `error: cannot read: <path>` and exit 1. Before, earlier files were already hashed or copied to the snapshot, and the error was a raw shell message. Readable files give the same output. New check in `scripts/test-hash-source.sh`.
- `derive-repo-id.sh ""` now prints one usage line and exits 1. Before, an empty directory argument was read as the current directory, so a caller with an unset variable got the wrong repository ID. No argument still means the current directory. New checks in `scripts/test-repo-id.sh`.
- `install.sh` with `HOME` unset now prints `error: HOME is not set; ...` and exits 1. Before, it printed a shell error with a file and line number and exited 2, and `--help` failed too. The check now runs after the options are read, so `--help` works. Nothing is written. 10 new checks in `scripts/test-install.sh`.
- `check-persona.sh` now refuses a custom persona that holds bytes that are not valid UTF-8, when `iconv` is installed. Before, such bytes went into the stored value. Valid text is unchanged. New check in `scripts/test-persona.sh`.

### Docs
- Roadmap item 63 added: CI does not yet check the plugin manifests and hook path as a whole. No code changed.
- README no longer says no eval pass rates are published. It now points to the one recorded run in `eval/RESULTS.md` and says it is one run on one model. New CI step `scripts/test-check-eval-claims.sh` fails when the scenario count differs between the README, `eval/README.md` and `eval/scenarios`, or when the README denies results that `eval/RESULTS.md` records.

### Security
- MCP server dependencies updated to clear two high severity `npm audit` findings: `@modelcontextprotocol/server` 2.0.0 to 2.4.0 and `zod` 4.4.3 to 4.6.7 (dev client 2.0.0 to 2.4.0). The server uses stdio only, so the HTTP advisories likely did not apply. Tools, resources and behavior are unchanged. `npm audit` now reports 0 vulnerabilities.

### Changed
- Docs: `docs/quickstart.md` now has a "Requirements and platforms" section. It lists every tool the scripts call, says Linux is tested in CI, macOS is written for but not tested, and Windows is not supported. A new CI step checks the list against the scripts. No script changed.
- Fix: `stats.sh` with no argument now prints one usage line and exits 1. Before, it printed a shell error with a file and line number and exited 2, unlike every other script. Correct calls give the same output. New check in `scripts/test-stats.sh`.

### Changed
- Fix: `install.sh` now copies the new skill to a staging folder and swaps it in only when the copy is complete. Before, it deleted the old install first, so a failed copy (for example a full disk) left no skill and still looked like success. Now the old install stays and the installer exits 1 with one error line. Normal installs, upgrades, dry runs and uninstalls are unchanged. New checks in `scripts/test-install.sh`.
- Fix: the recall hook drops bytes that are not valid UTF-8 from a repository name. Before, a name with such a byte (for example from a hand edit in a Latin-1 editor) made the hook output invalid UTF-8, which a host may refuse on every prompt. Valid names, including accented ones, are unchanged. New check in `scripts/test-reschedule.sh`.
- Fix: the recall hook names at most 5 due repositories, then `, and N more`. Before it named all of them, so 60 due repositories added a 1.9 KB line to the agent context on every prompt. Five or fewer are unchanged. New checks in `scripts/test-reschedule.sh`.
- Eval: first full run of all 15 scenarios recorded in `eval/RESULTS.md`: 15 of 15 passed, one run on the default model, Save Point 0.12.0. Raw log in `eval/results/`. This is one run, not a rate.
- Fix: `eval/record-results.sh` was not executable, so `./record-results.sh` as written in the eval README failed with permission denied. It is now executable.
- Fix: the recall hook now shows a hand-edited `repository_name` without its quotes or trailing note. Before, `"acme"  # client` appeared as written in the nudge. Normal names are unchanged. New check in `scripts/test-reschedule.sh`.

### Docs
- ROADMAP.md: new item 47 (scripts that ignore extra arguments) and a new question for the owner, item 9 (what the recall hook should do when a nudge is not acted on). No code changed.

### Changed
- Fix: `derive-repo-id.sh`, `hash-answer.sh` and `stats.sh` now print one usage line and exit 1 when given more arguments than they take. Before, `derive-repo-id.sh /a /b` used `/a` and exited 0, `hash-answer.sh a b` hashed only `a`, and `stats.sh d1 d2` reported only `d1`. Correct calls give the same output. New checks in `scripts/test-repo-id.sh`, `scripts/test-hash-answer.sh` and `scripts/test-stats.sh`.
- CI now fails if a script that is run directly (`save-point/scripts/*.sh`, `install.sh`) loses its executable bit in git (`scripts/check-modes.sh`, tested by `scripts/test-check-modes.sh`). CI and tests only. No skill script changed.
- Fix: the recall hook reads `profile.md` and `scheduler.md` files that start with a byte-order mark (some Windows editors add one). Before, every setting in such a file was missed, so `interruption_style: manual_only` or `daily_limit: 0` did not stop nudges. Files without a mark behave the same. 4 new checks in `scripts/test-reschedule.sh`.
- Fix: `stats.sh` reads a recall.md field with quotes around the value, such as `stage: "2"` or `last_quality: 'solid'`. Before, the stage was missed and the quality was counted as `"solid"`. Unquoted files give the same output. 1 new check group in `scripts/test-stats.sh`.
- Fix: the recall hook reads the `minimum_gap` unit in any case and ignores spaces, so `3H` is 3 hours and `90 M` is 90 minutes. Before, `3H` was read as the 90 minute default, which shortened a gap the person made longer. `3h`, `90m` and unreadable values behave as before. 9 new checks in `scripts/test-reschedule.sh`.
- Fix: the MCP server now stops at start, with a plain message, when `SAVE_POINT_SKILL_DIR` (or the default skill folder) has no `SKILL.md`. Before, it started and every client got `Internal server error`. A good folder behaves the same. 3 new tests.
- Fix: the recall hook no longer exits 2 on a hand-edited number with a leading zero, such as `minimum_gap: 08m`. Exit 2 blocks the prompt. `08m` now reads as 8 minutes. Other values behave the same.
- Tests: `scripts/test-reschedule.sh` now parses the recall hook output as JSON for seven hostile repository names. Test only. No skill script changed.
- CI now checks that relative links in Markdown files point at files that exist (`scripts/check-links.sh`, tested by `scripts/test-check-links.sh`). CI and tests only. No skill script changed.
- Fix: `stats.sh` reads a `recall.md` field that ends in a hand-written note, such as `- stage: 2 # note`. Before, that stage was not counted and the quality was counted under the word `note`. Files without notes give the same numbers.
- Fix: `stats.sh` counts a heading that ends in an HTML comment, such as `## q2 — solid @ date <!-- note -->`. Before, any line holding `-->` was skipped, so the close was missing from the HUD totals. Headings inside a comment block are still skipped. Only that case changes.
- Fix: the recall hook reads an unknown `cross_repo_recall`, such as `false`, `no` or a typo, as `off`. Before, only the exact text `off` kept other repositories out, so a typo let the hook name a different repository in the current session. Empty and `on` (any case) behave the same. Only the hook changed. The `profile.md` template notes the rule.
- Fix: the recall hook reads an unknown `interruption_style`, such as `manual-only`, as an opt-out. Before, only the exact text `manual_only` stopped nudges. Empty and `natural_boundaries` behave the same.
- Fix: the recall hook now reads quoted and commented profile values. `interruption_style: "manual_only"` or `daily_limit: 0 # none` were ignored before, so the hook still nudged. Bare values behave the same.
- Fix: `questions_per_interruption: 0` now means no unsolicited prompts, like `daily_limit: 0`. Before, the recall hook nudged and told the agent to offer at most 0 questions. Other values behave the same.
- Fix: the recall hook no longer exits 2 (which blocks the prompt) when `HOME` and `SAVE_POINT_HOME` are both unset, and no longer prints invalid JSON when a repository name holds a control character. Normal setups behave the same.
- The long inline script checks in `ci.yml` now live in `scripts/test-repo-id.sh`, `scripts/test-reschedule.sh`, `scripts/test-persona.sh` and `scripts/test-stats.sh`. CI calls them. A contributor can run each with `sh scripts/<name>.sh` from any directory. The checks are the same text as before. No skill script changed.

### Fixed
- `hash-answer.sh` given a missing file or a directory now prints `hash-answer.sh: not a file: <path>` and exits 1. Before, it printed a shell message and exited 2 or 4. Digests of real files and stdin are unchanged. 6 new checks in `scripts/test-hash-answer.sh` (18 total).
- `install.sh` now refuses any argument after the host, such as `./install.sh claude --dry-run`. Before, the extra argument was ignored, so that line wrote a real install, and `./install.sh --uninstall claude --bogus` still uninstalled. It now prints `unexpected argument` and exits 1 before writing anything. Options before the host work as before. 14 new installer checks (103 total).
- `check-persona.sh` now counts a custom persona's length in characters in every locale. Before, in the C locale (no `LANG` set, common for hooks and agents) it counted bytes, so a non-English description of about 100 characters was refused as too long. Limit stays 200 characters. English text and stored values are unchanged. 4 new checks in `scripts/test-persona.sh`.
- The recall hook now ignores a `last_prompt_at` that is in the future. Before, a value written while the clock was wrong kept the hook silent until that date. Normal values behave the same, and the daily cap and minimum gap still apply.
- The recall hook now stays quiet when `daily_limit` is `0`. Before, it still nudged on the first prompt of each day. Default and non-zero limits behave the same.
- `stats.sh` given a directory that does not exist now prints `error: not a directory: <path>` and exits 1. Before, it printed a full block of zeros, which the question HUD could show as lifetime numbers. An existing directory with no history still gives zeros. 1 new check group in `scripts/test-stats.sh`.
- `derive-repo-id.sh` run outside a git repository now prints one line that names `--doc` and exits 1. Before, it printed git's `fatal: not a git repository` and exited 128. Output for repositories and `--doc` is unchanged. No id changed.
- `install.sh` now keeps a symlinked `~/.claude/settings.json` a symlink. Before, adding or removing the recall hook replaced the link with a plain file with mode 0600 and left the linked file without the hook. It now edits the linked file, keeps its permissions, and no longer rewrites non-ASCII text as `\uXXXX` escapes. Ordinary files behave as before. 7 new installer checks (71 total).
- The MCP server now starts when `SKILL.md` has Windows line endings or a byte order mark, as a checkout with git autocrlf produces. Before, it stopped with "SKILL.md is missing YAML frontmatter". LF files behave as before. 1 new test (10 total).
- The recall hook command is now quoted, in the entry `install.sh` writes, in `hooks/hooks.json` and in the README snippet. Before, a space in `HOME` (or the plugin folder) split the path and the hook failed with "not found" on every prompt. Existing entries are not rewritten: run `./install.sh --uninstall claude` then install again to get the quoted form. Nothing else changed. 5 new installer checks (64 total).
- `save-point/scripts/check-due.sh` no longer fails on absurdly large numbers (over 9 digits) in `daily_limit`, `questions_per_interruption`, `minimum_gap` or `prompts_today`. Before, a huge `prompts_today` printed `Illegal number` on every prompt and skipped the daily cap. Now such values in the profile use the default, and a huge `prompts_today` counts as at the cap. Ordinary files behave as before. No record format changed.
- `save-point/scripts/stats.sh` now reads files with CRLF line endings and trailing spaces. Before, a CRLF `recall.md` showed every stage as 0 and no tainted items, and a CRLF `savepoint.md` printed keys like `closes_failed^M`. The output for LF files is unchanged. No record format changed. A CI step checks a CRLF case.

### Added
- `scripts/test-hash-source.sh`: 10 check groups for `hash-source.sh` (raw byte digests, snapshot copies named by digest, directory and file modes, edits get their own copy, error paths, no snapshot directory for a bad file list). CI runs it. No script changed.
- `scripts/test-hash-answer.sh`: 12 checks that pin the digest `hash-answer.sh` gives for fixed inputs (CRLF, quote markers, trailing newlines, file and stdin, missing file). CI runs it. No script changed.
- `./install.sh --help` and `-h` print usage and exit 0. Before, both failed with `unknown host`. Nothing is written. Other arguments parse as before. Quickstart mentions it.
- `./install.sh --dry-run [host]`: prints every file a real install would write and the hook entry it would add, and writes nothing under HOME. It is refused with `--uninstall`. A piped dry run still clones to a temp dir. Normal installs are unchanged. 13 new installer checks (59 total), including a before and after listing of HOME.
- CI job `mcp-node20`: runs `npm ci`, `npm run check` and `npm test` for the MCP server on Node 20, the minimum in `package.json`. The Node 22 job is unchanged. CI only, no code changed.
- `mcp-server/test/errors.test.ts`: 6 tests for MCP server failure paths. Bad directory URIs (`..`, file, http, foreign scheme, non-directory), unknown `skills/get` URI, wrong `load_skill` name, missing `SKILL.md`, bad frontmatter, and dotfiles not served. Tests only. No server code changed.
- ROADMAP.md items 60 and 61 from a fresh audit. Docs only.
- ROADMAP.md items 13 to 16 from a fresh audit. Docs only.
- `eval/record-results.sh`, `eval/RESULTS.md` and `eval/results/`: turns saved `eval/run.sh` output into a dated table row and keeps the raw log. It refuses a run that did not finish or whose summary disagrees with its scenario lines. `scripts/test-record-results.sh` (8 checks) runs in CI. One real run is recorded: s01, 1 of 1. No harness or assert changed.
- `docs/state-formats.md`: the on-disk fields of `profile.md`, `scheduler.md`, `recall.md`, `savepoint.md` and `snapshots/`, linked from the README. A CI step fails if a template field is missing from the page. No format changed.
- CI step `verify shell hygiene`: `sh -n` on every tracked `.sh` file, a check that no shell script is missing the `.sh` name, and `shellcheck` at warning level on all scripts outside `eval/`. The step also checks that shellcheck can fail. No script changed.
- `docs/teams.md`: what a team should never share, shared machines, client separation, turning interruptions down, pinning a version, and removal. The README links to it. A CI step checks the setting names against `assets/profile.md` and the commands against the README.
- `docs/quickstart.md`: install, first session, what you will see, turning interruptions off, removal, and troubleshooting. The README links to it. A CI step checks that the installer flags, messages and commands the doc names still exist.
- `./install.sh --ref <tag|branch>`: pin, upgrade or roll back to a ref. It writes a `VERSION` file into the installed skill and prints the version. Without `--ref`, installs behave as before. A failed ref leaves the current install alone, and `~/.save-point` is never touched. 12 new installer checks (46 total).
- `./install.sh --uninstall [host]`: removes the skill and the recall hook entry from `~/.claude/settings.json`, and never touches `~/.save-point`. A settings file with no Save Point entry is not rewritten. Installing is unchanged.
- `scripts/test-install.sh` and a CI step: 34 checks on fresh install, repeat install, other hooks kept, malformed settings untouched, single-host installs, unknown host, and uninstall.
- `SECURITY.md` and `docs/security-and-privacy.md`: what Save Point reads, writes and sends, with the file behind each claim. A CI step fails if a script uses a network tool or the MCP server imports a network or process module.
- `scripts/check-versions.sh` and a CI step that fails when the version differs between `plugin.json`, `package.json`, `package-lock.json` and `server.ts`. `docs/maintenance.md` says where to edit.
- ROADMAP.md: a ranked list of what stands between Save Point and team adoption.
- CHANGELOG.md and DEV-DIGEST.md.
- AGENTS.md and the `dev` branch track (already on dev before this entry).

## 0.12.0

Question personas, with eval scenarios s14 and s15. See the git history for detail. Earlier versions were not logged in this file.
