# Dev digest

What is on `dev` and not yet on `main`. Written for a two-minute read.

Last updated: 2026-11-30 (item 81, audit).

## On dev now

- Docs only: a sixth audit looked at this digest itself. It is too long to read in two minutes. Added roadmap item 81 to shorten it. Nothing you run changed.

- Docs only: a fifth audit pass (all test and check scripts, the MCP server tests, every quickstart step in a clean home folder) found no defect. Nothing you run changed.

- Docs only: the README install section now says you can name more than one host. Nothing you run changed.

- Docs only: a fourth audit pass (scheduling, hashing, stats and due-check scripts with odd input) found no defect. Nothing you run changed.
- Docs only: a third audit pass (repeated host names in the installer, odd input to the persona script) found no defect. No ready items are left. Nothing you run changed.

- New: `./install.sh claude codex` installs for two or three hosts in one command, and the same works for `--uninstall` and `--dry-run`. A wrong name stops the run before anything is written. Options still go before the host names. Single-host use is unchanged.

- Docs only: a second fresh audit (clean install, rerun, uninstall, symlinked and mode 600 settings files, a read of the scripts and MCP server) found no defect. It added one low-value ready item: let the installer take two hosts in one command (item 76). Nothing you run changed.

- Docs only: decided not to add an eval scenario for `/save-point settings`, since it only prints and writes nothing. Roadmap items 72 and 74 are closed. No ready items are left, so the next run does a fresh audit. Nothing you run changed.

- Tests only: a new eval scenario checks that choosing "Later" on a due question sets a snooze about four hours out, records no failure, and changes nothing else. It passed once, 1 of 1, and is in the results table. Only `settings` has no scenario left, and it may not need one (roadmap item 74). Nothing you run changed.

- Tests only: two new eval scenarios check that `flow 4h` and `resume` set and clear the pause, and that `repetition intensive` and `adaptive` switch the mode and change nothing else. Both passed once, 2 of 2, and are in the results table. `settings` and snooze still have no scenario. Nothing you run changed.

- Evidence only: scenario 16 now has a recorded run in the results table, 1 of 1 passed on the default model. Nothing you run changed.

- Docs only: a fresh audit found no code defect. It found two gaps in the measuring. Scenario 16 has no row in the results table (item 71). The `flow`, `resume`, `settings`, `repetition` and snooze controls have no eval scenario (item 72). Both need a model command line tool to finish. Nothing you run changed.

- Fix for macOS, not run on a Mac: two scripts used sed syntax that macOS sed reads differently. One is the answer hash script. The other is the recall hook, which could cut a trailing letter t from a repository name in the nudge. Linux output is unchanged. A new CI check stops the pattern coming back.

- New, opt-in: `./install.sh --require-hook` exits 1 if the recall hook could not be registered, so a rollout script can see it. The skill is still installed. Without the flag the installer behaves as before.


- Docs and CI: `CONTRIBUTING.md` now tells outside contributors to read `AGENTS.md` and open pull requests against `dev`, and lists every test script. A new CI check keeps it that way. Nothing you run changed.

- Docs only: a fresh audit found that `CONTRIBUTING.md` never tells an outside contributor to open pull requests against `dev`, and lists only some test scripts. Added as roadmap item 68, ready. Nothing you run changed.

- Tests only: a new eval scenario checks that `/save-point interruptions off` and `on` work and change nothing else. It passed once, 1 of 1. It is not yet in the recorded results table.

- Security, CI only: the CI workflow now asks for read-only access to the repository. Before, it used the repository default, which can allow writes. A new check fails CI if that setting is removed or a write scope is added. Nothing you run changed. Question 13 for you: pin CI actions to commit SHAs?

- Fix: the MCP server's skill digests are now the hash of the file bytes, so `sha256sum` on a file matches the published digest. Today's files are plain text, so no digest changed.

- New: `./install.sh --version` prints the version of the checkout and installs nothing. Useful before you roll it out to a team. Other installer behavior is unchanged.
- Docs only: a fresh audit added two small roadmap items. The installer has no `--version` flag (item 64). The MCP server hashes skill files after decoding them as text, so a non-text file would get a digest that does not match the file (item 65, reproduced with node). Both are ready. Question 12 for you: Dependabot, CODEOWNERS and branch protection on `main`. No code changed.
- CI only: a new check reads the plugin install files together. A comma error, a renamed hook script or a lost executable bit would have broken `/plugin install` and passed CI. It now fails CI. Nothing you run changed.
- Docs only: a fresh audit found that CI never checks the plugin install files (manifests and the hook script path). A typo there would break `/plugin install` and pass CI. Added to the roadmap as item 63, ready. Nothing you run changed.
- Fix: `hash-source.sh --snapshot <dir>` used to change the mode of a folder that already existed. `--snapshot .` made the current folder owner-only. It now sets owner-only mode just on a folder it creates. Snapshots in new folders are unchanged.
- Fix: the recall hook now reads only proper timestamps (`2026-11-30T09:00:00Z`) in `scheduler.md` and `recall.md`. Before, a hand-typed word like `tomorrow` could silence the hook or make a repository due, and macOS would have read it differently. Real files written by the skill are unchanged.
- Docs only: a fresh audit found two gaps and added them to the roadmap. The recall hook reads loose words like `tomorrow` in a timestamp field, so a hand edit can silence it (item 60, ready). The stats script counts skipped and deferred entries as closes, though SKILL.md says they are not (item 61). That one is your call: Needs the owner 11. Nothing you run changed.
- Fix: the source hash script now stops with one clear error if a file cannot be read, before it prints or copies anything. Before, it could leave digests and snapshots for only some files. Readable files are unchanged.
- Fix: the repository ID script, given an empty path, used to quietly use the current folder. It now refuses with one usage line. A script that passed an unset variable would have saved state under the wrong repository. Normal use is unchanged.
- Fix: running the installer with no `HOME` set now gives one plain error line and exit 1, and `--help` still works. Before, it showed a shell error and exited 2. Normal installs are unchanged.
- Fix: a custom question persona with bytes that are not valid text is now refused, instead of being saved into `profile.md`. Normal text, including accented and non-English text, is unchanged.
- Docs and CI: the README said no eval results were published, but one full run is recorded. I fixed the sentence. A new CI check now fails if the scenario count differs between the README, the eval docs and the scenario files, or if the README denies recorded results.
- Security: the MCP server's libraries had two high severity warnings from `npm audit`. I updated them. The server only talks over stdio, so the warnings probably did not apply, but a company scanner would have flagged them. All 13 tests pass. Question for you: should CI run `npm audit`? See Needs the owner 10.
- Docs: the quickstart now says what Save Point needs (which shell tools, python3 only for the hook install, Node 20 for the MCP server) and which systems are tested. Linux is tested. macOS is untested. Windows is not supported. A CI check keeps the list true. No script changed.
- Fix: the stats script, run with no argument, now prints one usage line and exits 1 like the other scripts. Before, it printed a shell error and exited 2. Correct calls are unchanged.
- Docs only: another audit found two small gaps and added them to the roadmap, items 52 and 53. The stats script gives a confusing error and exit code 2 when run with no argument. No document says which operating systems Save Point supports. Nothing you run changed.
- Fix: upgrading Save Point no longer deletes your working install first. If the copy fails, for example on a full disk, the old install stays and the installer says so and exits with an error. Before, you could end up with no skill and a success message.
- Fix: a repository name with a byte that is not valid text could make the recall hook send broken output on every prompt. The hook now drops such bytes. Normal names are unchanged.
- Fix: the recall nudge now names at most 5 repositories and says how many more are due. Before, someone with many repositories paid for a long line on every prompt.
- Eval: the full 15 scenario eval was run once and recorded: 15 of 15 passed on the default model. One run is not a pass rate, and model replies vary. Also fixed `eval/record-results.sh`, which was not executable.
- Fix: if you wrote a repository name in quotes or with a note in `recall.md`, the recall nudge showed the quotes and the note. It now shows the plain name.
- Fix: the repository id, answer digest and stats scripts now refuse extra arguments with one usage line. Before, a second path was silently ignored, which could send records to the wrong folder. Correct calls are unchanged.
- Docs only: a fresh audit found no new defect in the code. It added one small roadmap item (three scripts silently ignore extra arguments) and one question for you, Needs the owner 9: the recall hook adds its nudge to every prompt until a question is delivered. Nothing you run changed.
- CI only: a check that the recall hook script and the installer keep their executable bit. If it were lost, the hook would error on every prompt. Both are fine today.
- Fix: if you saved `profile.md` in an editor that adds a hidden byte-order mark (some Windows editors do), the recall hook ignored the whole file, including a `manual_only` opt-out. It now reads those files correctly.
- Fix: the stats numbers now read a recall field a person put in quotes, such as `stage: "2"`. Before, that stage was missed.
- Fix: `minimum_gap: 3H` (capital unit) was read as the 90 minute default, so the hook nudged sooner than you asked. It now reads `3H` and `90 M` the same as `3h` and `90m`.
- Fix: the MCP server now refuses to start, with a clear message, if its skill folder path is wrong. Before, it started and every client saw only "Internal server error".
- Fix: the recall hook could block your prompt if `minimum_gap` had a leading zero, such as `08m`. It now reads that as 8 minutes.
- Fix: the answer digest script now gives a plain one line error for a mistyped file path. Digests are unchanged.
- Tests only: the recall hook output is now checked as valid JSON for odd repository names. Nothing you run changed.
- CI only: a check that fails when a link in a Markdown file points at a missing file. All links are fine today. Plus one new question for you in ROADMAP.md item 38: what `daily_limit: off` should mean.
- Fix: the stats numbers now read a recall field you annotated by hand, such as `stage: 2 # note`. Before, that stage was missed.
- Fix: the stats numbers now count a heading you annotated by hand with an HTML comment at the end. Before, that close was left out.
- Fix: `./install.sh claude --dry-run` used to ignore the flag and install for real. The installer now refuses any argument after the host. Flags before the host work as before.
- Fix: a typo in `cross_repo_recall` (for example `false`) now keeps repositories separate in the recall hook instead of letting another repository's name show up. `on` and `off` behave as before.
- Fix: a typo in `interruption_style` (for example `manual-only`) now keeps the recall hook quiet instead of leaving nudges on.
- Fix: `questions_per_interruption: 0` now turns unsolicited prompts off, as `daily_limit: 0` does. More tests for the recall hook's quiet rules.
- Working rules for contributors (AGENTS.md) and CI that also runs on `dev`.
- ROADMAP.md: ten ranked items toward team-ready software, plus six decisions that are yours.
- CHANGELOG.md with an Unreleased section.
- A CI check that the four version numbers agree, and `docs/maintenance.md`.
- A security policy (SECURITY.md) and a page on what Save Point reads, writes and sends. CI now fails if a script gains a network call.
- `./install.sh --uninstall [host]` removes the skill and the recall hook entry, and leaves your records alone. 34 installer tests run in CI. Normal installs behave as before.
- `./install.sh --ref <tag>` pins, upgrades or rolls back the install, and a `VERSION` file records what is installed. 46 installer tests in CI.
- A ten-minute quickstart with troubleshooting (docs/quickstart.md), linked from the README. CI checks it against the installer.
- A team guide (docs/teams.md): what never to share, shared machines, client separation, turning interruptions down, pinning, removal. Docs only. CI checks it against the profile template.
- CI now runs `sh -n` and `shellcheck` on all scripts. No script changed. Eval assert scripts are syntax checked only.
- A state formats page (docs/state-formats.md) that lists every field in the state files. Docs only. CI checks it against the templates.
- `eval/record-results.sh` and `eval/RESULTS.md`: a way to publish eval results from real runs, with the raw log kept. One run is recorded (s01, 1 of 1). Evals and asserts are unchanged.
- Fix: `stats.sh` now counts correctly in files with Windows line endings. Normal files give the same output.
- CI script checks moved into `scripts/test-*.sh` so you can run them locally. Same checks. No skill script changed.
- Tests for how the MCP server refuses bad requests (6 new, 9 total). Tests only.
- CI now also tests the MCP server on Node 20, the stated minimum. CI only.
- Fix: the recall hook no longer prints an error or skips the daily cap when a state file holds an absurdly large number. Normal files behave the same.
- `./install.sh --dry-run [host]` shows what an install would write and writes nothing. Normal installs are unchanged. 59 installer tests in CI.
- Fix: the recall hook now stays quiet instead of blocking your prompt when `HOME` is unset, and keeps its JSON valid for odd repository names. Normal setups behave the same.
- Fix: the recall hook now works when your home folder has a space in its path. Before, it errored on every prompt. Existing installs keep the old entry until you uninstall and install again. 64 installer tests in CI.
- Fix: the MCP server now starts when its skill file has Windows line endings. Before, it stopped at startup. Tests only plus a one line regex change.
- Fix: the installer no longer breaks a symlinked `~/.claude/settings.json` (dotfile managers). It edits the linked file and keeps its permissions. 71 installer tests in CI.
- `./install.sh --help` and `-h` now show the flags and hosts instead of an error. 89 installer tests in CI.
- Fix: a custom persona in a non-English language is no longer refused as too long when no locale is set. English text behaves the same.
- This digest.

The only behavior changes are the new uninstall, `--ref` and `--dry-run` options. The quickstart, team guide and state formats page are docs only. Install, question selection, grading and record formats are unchanged, so the study is not affected.
- Audit only: two new small items in ROADMAP.md (`install.sh --help` fails today; the repo id script shows a raw git error outside git). No code changed.
- Fix: `stats.sh` now reports an error for a path that is not a directory. Before, a typo gave a block of zeros that looked like real stats. Real directories behave the same.
- Test only: `scripts/test-hash-answer.sh` pins the answer digest for fixed inputs, so a change to how answers are hashed fails CI. No script changed.
- Test only: `scripts/test-hash-source.sh` covers the source hash and snapshot script, which had no test. No script changed. One open question for you in ROADMAP.md item 27.
- Fix: the recall hook no longer goes silent when `last_prompt_at` holds a date in the future (a wrong clock). Normal behavior is unchanged.

## Decisions waiting for you

See "Needs the owner" in ROADMAP.md. The most important: whether to tag a release (latest tag is v0.9.0, the version is 0.12.0), and whether to add a format marker to the state files.
- Fix: the repository id script now says to use `--doc` when run outside a git repository, instead of a raw git error. Ids are unchanged.
- Fix: setting `daily_limit: 0` now really turns off recall nudges. Before, one still came each day. Other limits behave the same.

## Next up

A fresh audit in run 13 added four small roadmap items (the first three are now done): a Node 20 CI leg, the recall hook fix, and an installer dry run (still to do). Roadmap item 7 still waits on your answer about a macOS runner (Needs the owner 6). A full 15 scenario eval run is worth making by someone with time and a login (about 90 model calls).
- Fix: the recall hook now honors hand-edited profile values written with YAML quotes or a trailing comment, such as `interruption_style: "manual_only"`. Before, that opt-out was ignored. Bare values behave the same.
- Audit only: one new small item in ROADMAP.md (`hash-source.sh` does not check that a file is readable). Found by reading the code, not yet reproduced. No code changed.
