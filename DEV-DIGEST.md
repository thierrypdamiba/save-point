# Dev digest

What is on `dev` and not yet on `main`. Written for a two-minute read.

Last updated: 2026-12-30 (item 255). Rule for runs: add one line to the right group below, with the roadmap item number. Do not add audit-only passes here. Full detail is in `CHANGELOG.md` and `ROADMAP.md`.

## Decisions waiting for you

Full list: "Needs the owner" in `ROADMAP.md` (19 items). The ones that matter most:

- Tag a release? Version is 0.12.0, latest tag is v0.9.0 (1, 4).
- Add a format marker to state files? It touches record formats and the study (2).
- Count `skipped` and `deferred` as closes in stats? SKILL.md says no, the script says yes (11, item 61).
- Recall nudge repeats on every prompt until a question is delivered. Change that? (9)
- Meaning of `daily_limit: off` (8). Publish the MCP server to npm (3). macOS CI runner (6). Should a worktree of a no-remote repository share its ID? (15). Dependabot, CODEOWNERS, branch protection, CI action SHA pins, `npm audit` in CI (10, 12, 13). Slow or pause the hourly maintainer, which has found no defect for many runs (19).

## New options (opt-in, defaults unchanged)

- `./install.sh --uninstall [host]` removes the skill and the hook entry, keeps your records (3).
- `./install.sh --ref <tag>` pins, upgrades or rolls back. A `VERSION` file records it (4).
- `./install.sh --dry-run [host]` writes nothing and shows what would change (16).
- `./install.sh --help` and `-h` show flags and hosts (21). `--uninstall --dry-run` previews a removal (230).
- `./install.sh --version` prints the checkout version and installs nothing (64).
- `./install.sh --require-hook` exits 1 if the hook was not registered (69).
- `./install.sh claude codex` accepts several hosts in one command (76).

## Fixes to behavior

Recall hook (`check-due.sh`):
- Stays quiet and exits 0 on odd input: no `HOME`, huge numbers, leading zeros, odd repository names, bad UTF-8, unreadable state files (15, 17, 41, 50, 244).
- Reads hand-edited values: quotes, trailing notes, byte-order mark, `3H` unit case, ISO timestamps only (30, 43, 45, 60), space before the colon (216).
- Opt-outs hold, even if the fence line has a trailing space (86): unknown `interruption_style` stays quiet, unknown `cross_repo_recall` is off, `daily_limit: 0` and `questions_per_interruption: 0` mean no unsolicited prompts (25, 28, 31, 32).
- Cheaper per prompt with many repositories: 100 repositories 0.64 s to 0.23 s (88), and 500 due repositories 4.4 s to 2.2 s (169). A future `last_prompt_at` no longer mutes it (29). Nudge names at most 5 repositories (49). Works with a space in the path (18). Quotes and notes in `recall.md` names are stripped (48).

Installer (`install.sh`):
- `--ref` with no tag (a flag in its place) is refused before any clone (104). Keeps a symlinked `settings.json` a symlink (20). Does not delete the working install if the copy fails (51). Refuses arguments after the host (35). Plain error when `HOME` is unset (57). Edits a `settings.json` that starts with a byte-order mark (229).

Other scripts:
- `stats.sh`: reads CRLF files, trailing notes, quotes, HTML comment headings; reads a byte-order mark (246); errors on a missing directory or no argument instead of printing zeros (11, 23, 33, 36, 44, 52).
- `derive-repo-id.sh`: plain error outside git, refuses an empty path or extra arguments, accepts a path starting with a dash (22, 47, 58, 112), drops credentials in full even with an unencoded `@` (247).
- `hash-source.sh` accepts `--` before file names (116). `hash-source.sh` and the answer digest script: refuse extra arguments, check files are readable (the answer digest also refuses a NUL byte, 100, and removes its temp file on a signal, 117), keep an existing folder's mode, plain error for a bad path or a snapshot path that is a file (144), accepts `--` before the file (145), refuse an empty answer (40, 47, 59, 62, 85).
- Persona: non-UTF-8 text refused, non-English text no longer wrongly too long (34, 56).
- `reschedule.sh` refuses an interval list with an empty entry such as `1,,2`, not dropping it (255). macOS sed escapes removed from two scripts. Not run on a Mac (70). Two test scripts no longer use GNU-only `sed -i`, and CI checks it (160).
- MCP server: starts on CRLF `SKILL.md`, fails clearly on a wrong folder or a symlinked `SKILL.md` (103), digests hash file bytes, dependencies updated for two high advisories and a dev-only critical one (19, 42, 54, 65, 120).

## CI and tests

- The plugin manifest now carries license, repository and homepage, and CI checks them (130).
- CI checks: the Codex agent manifest keeps its three fields and the `$save-point` name (219), README names every scenario that failed in a recorded run (147), four version numbers agree (1), no network calls in scripts (2), `sh -n` and `shellcheck` (7), quickstart, teams and state-format docs match the code (5, 6, 9), Markdown links and their #anchors (37, 102), executable bits (46), plugin install files (63), read-only CI token and a timeout on every job (66, 127), README matches eval counts (55), CONTRIBUTING (68), this digest stays under 60 lines (131).
- Test scripts: installer (181 checks), recall hook, stats, hashing, persona, repo id. MCP server tests on Node 20 and 22 (18 of 18 locally, one starts the real process and talks to it, 234) (3, 12, 13, 14, 24, 26, 39). Scheduling script checked on 1600 inputs against the SKILL.md rules (90).
- Eval: 22 scenarios; s20 to s22 are new. Runs of the three gave 1 of 3, 3 of 3, 2 of 3 and 2 of 3. The last s21 failure was a personal rule on the test machine blocking the sandbox repo, which the eval README now warns about (113, owner decision 16), and each fails when its SKILL.md rule is removed (96). `run.sh` checks names before spending tokens (82) and exits 3 if a run changes the real `~/.save-point` (91). s01 to s15 passed once together, s16 to s19 passed once each. Table in `eval/RESULTS.md` (8, 67, 71, 72). `record-results.sh` no longer overwrites a same-day log (97). `elapse-days.sh` gives a usage line with no arguments (121).

## Docs

- Audit passes with no defect now live in `docs/audit-log.md`, so `ROADMAP.md` lists only work to do (175).
- `SECURITY.md`, `docs/security-and-privacy.md`, `docs/quickstart.md`, `docs/teams.md`, `docs/state-formats.md`, `docs/maintenance.md` with a release checklist, repository ID rules in `state-formats.md` (98), `AGENTS.md`, `CHANGELOG.md`, `ROADMAP.md` (2, 5, 6, 9, 53, 79, 94). Quickstart and team guide say how to remove a plugin install (110). Issue templates warn that issues are public (83). `teams.md` states the context cost of `SKILL.md`, about 10,000 tokens estimated; CI fails above 45000 bytes (129).

## Study impact
Question selection, grading, default schedules and record formats are unchanged. Hand-edited state files now read more forgivingly, so odd files may behave differently from before. Ordinary files behave the same.
