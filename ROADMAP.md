# Roadmap

Ranked by what stands between today's Save Point and software a company could adopt. Most valuable first. Sizes: small (under a day), medium (a few days), large (a week or more).

Status key: `ready` means a run can pick it up. `blocked` means it needs an owner decision first. `done` means merged to dev.

Audit date: 2026-11-26 (first audit). Items 13 to 16 added by the run 13 audit. Items 17 to 99 added by later audits. Audited: README, SKILL.md, scripts, features, eval, install.sh, mcp-server, CI, plugin files.

Audit passes that found no defect are in `docs/audit-log.md`. Add a new one there, not here.

## Facts found in the audit

- Version `0.12.0` is written in four places by hand: `.claude-plugin/plugin.json`, `mcp-server/package.json`, `mcp-server/package-lock.json`, `mcp-server/src/server.ts`. The only git tag is `v0.9.0`. CI now checks that they agree.
- SECURITY.md and `docs/security-and-privacy.md` now exist (item 2). CHANGELOG.md exists.
- `install.sh` has an uninstall (item 3) and `--ref` pinning (item 4). It has `--dry-run`. The curl one-liner installs whatever is on `main` unless `--ref` is given.
- The installer's hook merge is now tested (item 3).
- CI runs shell checks and the MCP tests on one OS (ubuntu). The scripts target macOS users too. `sh -n` and `shellcheck` now run in CI (item 7); there is still no macOS job.
- The eval harness is not run in CI. `eval/RESULTS.md` now holds one recorded run (s01, 1/1). The full suite is not yet recorded.
- Team use is documented in `docs/teams.md`. Fleet rollout through device management is untested.

## Items

### 1. Version consistency check in CI
- Change: add a CI step that fails if `plugin.json`, `mcp-server/package.json`, and `server.ts` carry different versions. Document the one place a maintainer edits, in `maintenance.md`.
- Benefits: the owner at release time, and anyone who installs from the plugin marketplace and expects the version they were told.
- Verify: CI fails on a branch where one file is bumped alone, and passes when all three match.
- Size: small. Status: done (dev, see CHANGELOG). Checks four files, since `package-lock.json` also carries the version.

### 2. Security and privacy statement
- Change: add SECURITY.md (how to report a problem, what is in scope) and a docs page that lists exactly what Save Point reads, writes, and sends. Files it writes, where, with what permissions. States that the tool itself has no network calls and no telemetry. Say plainly that the host model sees whatever the skill reads.
- Benefits: a security reviewer at a company deciding whether to allow it.
- Verify: each statement is backed by a grep or test in the repo. Add a CI check that the scripts contain no `curl`, `wget`, or `nc` calls.
- Size: small. Status: done (dev, see CHANGELOG). Uses GitHub private reporting. The CI check greps for network tools in scripts and network or process imports in the MCP server. `install.sh` is excluded because it runs `git clone` when piped, and the page says so.

### 3. Installer tests: hook merge, idempotency, uninstall
- Change: add CI tests for `install.sh` against a temp HOME. Cases: fresh install, second install (one hook entry only), existing settings with other hooks kept, malformed settings left untouched, single-host installs, unknown host. Add `./install.sh --uninstall [host]` that removes the skill and its hook entry, and test it.
- Benefits: anyone upgrading or removing it, and IT staff who need a clean removal.
- Verify: the new CI steps pass. Settings JSON is byte-identical after install then uninstall on a file that had no Save Point entry.
- Size: medium. Status: done (dev, see CHANGELOG). 34 checks in `scripts/test-install.sh`.

### 4. Upgrade path and pinned installs
- Change: let the installer take `--ref <tag>` so a team can pin a release. Print the installed version. Document upgrade and rollback in the README. Keeps `~/.save-point` state untouched, with a test that proves it.
- Benefits: a team lead who needs everyone on the same version, and the research study, which needs a fixed version.
- Verify: install with a ref from a local fixture repo, check the version file, check state files unchanged.
- Size: medium. Status: done (dev, see CHANGELOG). `--ref`, a `VERSION` file, and README upgrade and rollback notes. Tests use a local fixture repo through `SAVE_POINT_REPO_URL`. The curl one-liner still follows `main` (see Needs the owner 4).

### 5. Ten-minute quickstart and troubleshooting doc
- Change: add `docs/quickstart.md`: install, first session, what you will see, how to turn off interruptions, how to remove. Add a troubleshooting list: skill not found in a running session, hook complaints after uninstall, python3 missing, Node too old for the MCP server.
- Benefits: a new person on a team who has never used it.
- Verify: follow the doc from a clean temp HOME and confirm each command works as written. Record the commands tried.
- Size: small. Status: done (dev, see CHANGELOG). `docs/quickstart.md`, linked from the README. The install, uninstall, and error messages were tried in a clean temp HOME. A CI step checks the doc against `install.sh` and the README command list.

### 6. Team and admin guide
- Change: `docs/teams.md`: what is safe to share (nothing in `~/.save-point`), shared machines, how to disable the hook for everyone, how to pin a version, what to tell a team about the study. No claims about adoption.
- Benefits: an engineering manager considering a rollout.
- Verify: every setting named in the guide exists in `assets/profile.md` or the README. A CI grep checks the names.
- Size: small. Status: done (dev, see CHANGELOG). `docs/teams.md`, linked from the README. A CI step checks the setting names against `assets/profile.md` and the commands against the README.

### 7. Shell hygiene in CI
- Change: run `sh -n` on every script and `shellcheck` if it can be installed in the runner. Fix findings that do not change behavior. Add a macOS job for the script steps, since `date -d` and `shasum` differ.
- Benefits: macOS users, who are likely most of the audience, and maintainers.
- Verify: CI green on both runners. Report any finding left unfixed.
- Size: medium. Status: done (dev, see CHANGELOG). Done: `sh -n` on all 27 tracked `.sh` files and `shellcheck` at warning level on every script outside `eval/`, with a check that it can fail. Not done: the macOS job (blocked on Needs the owner 6), and 5 shellcheck warnings in `eval/asserts` (the string test `\>` in s05, s09, s11, and an unused variable in s13). Those files hold integrity asserts, so they are only syntax checked until someone reviews a rewrite with the owner.

### 8. Published eval pass rates
- Change: write a small script that turns `eval/run.sh` output into a dated table in `eval/RESULTS.md` with model, scenario count, and passes. Commit results only from runs someone actually made.
- Benefits: a reviewer who wants evidence that the integrity rules hold, and the owner for the study.
- Verify: the table matches the raw run output saved next to it. Needs a model CLI, so this run type may be "not run" in some environments.
- Size: medium. Status: done (dev, see CHANGELOG). `eval/record-results.sh` and `eval/RESULTS.md`. Two runs are recorded: s01 only (1 of 1), and the full 15 scenario run on 2026-11-28 (15 of 15, one run, default model). `record-results.sh` is now executable, as the eval README shows it being run.

### 9. Upgrade-safe state format note
- Change: document the on-disk formats of `savepoint.md`, `recall.md`, `profile.md`, `scheduler.md` and add a `format_version` check plan. Do not change the formats.
- Benefits: anyone writing tooling on top, and the study analysts who compare versions.
- Verify: the doc matches the templates in `assets/`, checked by a CI grep for each field name.
- Size: small. Status: doc part done (dev, see CHANGELOG): `docs/state-formats.md`, with a CI check that names every template field. The format marker itself stays blocked on the owner (Needs the owner 2). No format was changed.

### 10. MCP server packaging
- Change: publish-ready package: a `files` list, a `prepare` build, README instructions that do not need a checkout path. Keep it private until the owner decides.
- Benefits: MCP-only users who cannot use native skills.
- Verify: `npm pack` in CI lists the expected files and the packed server starts and answers `list_skills`.
- Size: medium. Status: blocked on the owner (publishing decision).

### 11. Stats script reads CRLF state files
- Change: make `stats.sh` ignore a trailing carriage return and trailing spaces, as `check-due.sh` already does. Found in the run 11 audit.
- Benefits: anyone on Windows or with git autocrlf, whose HUD lifetime numbers were wrong.
- Verify: a CRLF fixture gives the same counts as the LF one. 
- Size: small. Status: done (dev, see CHANGELOG). CI step `verify stats script reads CRLF files`. Run before the fix: stage2 showed 0 and a key ended in a carriage return.

### 12. Run the inline CI script checks locally
- Change: move the long inline `run:` blocks in `ci.yml` for the skill scripts into files under `scripts/` that CI calls, so a contributor can run them with `sh`. No check may be weakened in the move.
- Benefits: contributors, who today must copy shell out of YAML to test a script change.
- Verify: CI passes with the same checks. Each block runs locally to the same result.
- Size: medium. Status: done (dev, see CHANGELOG). Four files under `scripts/`: repo id and document identity, reschedule and hooks, persona, stats (LF and CRLF). Text moved unchanged. Other CI steps (network, shell hygiene, doc checks) stay inline since they grep the repo and are short.

### 13. MCP server error-path tests
- Change: add tests for the failure paths of the MCP server. Today the 3 tests only cover the working paths. Cases: `resources/directory/read` with a `..` URI, a foreign scheme, and a file URI (all must be refused); `skills/get` with an unknown URI; `load_skill` with a name other than `save-point`; a skill directory with no `SKILL.md` makes startup fail with a clear error; frontmatter without a string name or description is refused; dotfiles in the skill directory are not served.
- Benefits: a security reviewer who wants proof that the server only serves the skill directory, and a maintainer changing the catalog code.
- Verify: `npm test` runs the new cases and passes. Each refusal case fails when the guard in `skill-catalog.ts` is removed. The audit run tried the first five by hand: all behaved correctly, none are tested.
- Size: small. Status: done (dev, see CHANGELOG). 6 new tests in `mcp-server/test/errors.test.ts`. Removing the dotfile skip, the `skills/get` guard or the SKILL.md check each makes a test fail. Removing the directory prefix check alone does not: the later empty-directory check also refuses those URIs, so the prefix check is a second guard. The URIs are still tested.

### 14. Run the MCP tests on the oldest supported Node
- Change: `mcp-server/package.json` says `node >=20` and the README and quickstart tell people Node 20 works. CI only runs Node 22. Add a Node 20 leg to the CI matrix for `npm ci`, `npm run check` and `npm test`. If Node 20 fails, change the stated minimum instead.
- Benefits: an MCP-only user on Node 20, who is told it works and has no evidence.
- Verify: CI shows both legs green, or the docs and `engines` name the real minimum.
- Size: small. Status: done (dev, see CHANGELOG). Separate job `mcp-node20` in `ci.yml`. The result of the Node 20 leg is on the pull request.

### 15. Recall hook should not fail open on absurd numbers
- Change: in `save-point/scripts/check-due.sh`, a number with more than 18 digits in `daily_limit`, `prompts_today` or `minimum_gap` overflows shell arithmetic. Found in the run 13 audit: a huge `prompts_today` printed `[: Illegal number` on stderr on every prompt and the daily cap was skipped, so the nudge still fired. A huge `minimum_gap` wrapped and also let the nudge through. Make `digits_or` fall back to its default for values longer than 9 digits. The hook must still print nothing and exit 0 for any state file content.
- Benefits: anyone who hand-edits `profile.md` or `scheduler.md`, who today could get a stray error line on every prompt and a cap that does nothing. The change only touches values no honest file holds, so ordinary behavior and the study are unaffected.
- Verify: add cases to `scripts/test-reschedule.sh` (or a new `scripts/test-check-due.sh`) for each oversized field: stderr empty, exit 0, and the cap still holds. Ordinary values give the same output as before.
- Size: small. Status: done (dev, see CHANGELOG). `digits_or` now falls back to the default above 9 digits. An all-digit `prompts_today` over 9 digits counts as at the cap, so the hook stays quiet. 5 new cases in `scripts/test-reschedule.sh`. Before the fix the first case failed with `Illegal number` on stderr.

### 16. Installer dry run
- Change: `./install.sh --dry-run [host]` prints what it would copy and which settings entry it would add, and writes nothing. Test with a temp HOME that no file appears.
- Benefits: an IT reviewer who wants to see the effect before approving the install on a managed machine.
- Verify: a test compares the file tree and `settings.json` bytes before and after a dry run. Output names every path that a real install writes.
- Size: small. Status: done (dev, see CHANGELOG). A test lists HOME before and after a dry run and compares settings bytes. Another checks that every file of a real install is named in the dry run output.

### 17. Recall hook must fail open
- Change: `check-due.sh` exited 2 when neither `SAVE_POINT_HOME` nor `HOME` was set, and printed invalid JSON when a repository name held a control character such as a tab. Exit 2 blocks the person's prompt in Claude Code. Now it exits 0 quietly in the first case and strips control characters from names in the second.
- Benefits: anyone who runs the hook under a service account, container or minimal environment, and anyone with an odd repository name.
- Verify: `scripts/test-reschedule.sh` has 3 new checks. The first fails on the old script (exit nonzero with no HOME).
- Size: small. Status: done (dev, see CHANGELOG).

### 18. Recall hook command must survive a space in HOME
- Change: the installer wrote the hook command `$HOME/.claude/skills/save-point/scripts/check-due.sh` unquoted, and `hooks/hooks.json` did the same with `${CLAUDE_PLUGIN_ROOT}`. With a space in the path the shell split it and the hook failed with "not found" (exit 127) on every prompt. Both are now quoted. An existing unquoted entry is left alone, since the installer sees it as already registered.
- Benefits: anyone whose home folder or plugin folder has a space in it, who got an error on every prompt.
- Verify: `scripts/test-install.sh` has 5 new checks that install into a HOME with a space and run the registered command. Two fail on the old installer.
- Size: small. Status: done (dev, see CHANGELOG).

### 19. MCP server must start on a CRLF SKILL.md
- Change: `parseFrontmatter` in `mcp-server/src/skill-catalog.ts` matched only LF line endings and no byte order mark, so a skill folder checked out with CRLF made the server exit at startup. Found in the run 14 audit. It now accepts both.
- Benefits: an MCP-only user on Windows, or anyone with git autocrlf, who got "SKILL.md is missing YAML frontmatter" and no server.
- Verify: `mcp-server/test/errors.test.ts` has a test for CRLF and for a byte order mark. It failed before the fix with that error.
- Size: small. Status: done (dev, see CHANGELOG).

### 20. Installer must keep a symlinked settings file a symlink
- Change: `install.sh` wrote `settings.json` by replacing the path, so a symlink (as dotfile managers such as stow or chezmoi create) became a plain file with mode 0600, and the real file never got the hook. Found in the run 15 audit. It now writes to the file the link points to, keeps its mode, and keeps non-ASCII text as written. Install and uninstall both.
- Benefits: anyone who keeps `~/.claude/settings.json` in a dotfiles repo, whose link was silently broken and whose tracked file missed the hook.
- Verify: `scripts/test-install.sh` has 7 new checks. 3 of them fail on the old installer.
- Size: small. Status: done (dev, see CHANGELOG).

### 21. Installer answers --help and -h
- Change: `./install.sh --help` and `-h` print the usage line and the list of flags and hosts, and exit 0. Today both print `unknown host: --help` and exit 1, and the usage text exists only as a comment in the script. Found in the run 16 audit. Document the flags in `docs/quickstart.md`. Do not change how any other argument is parsed.
- Benefits: a new person or an IT reviewer who runs `install.sh --help` before running an installer on a managed machine, which is the normal first step.
- Verify: `scripts/test-install.sh` gets checks for `--help` and `-h` (exit 0, output names `--ref`, `--dry-run`, `--uninstall` and every host, nothing written to HOME). Both fail on the current installer.
- Size: small. Status: done (dev, see CHANGELOG). 18 new checks in `scripts/test-install.sh` (89 total). The old installer printed `unknown host: --help` and exited 1.

### 22. Repository id script gives a plain error outside git
- Change: `derive-repo-id.sh` run outside a git repository prints git's `fatal: not a git repository` and exits 128. Print one clear line that names the script and says to use `--doc` for a folder that is not a repository, and exit 1. The id output for valid repositories must not change.
- Benefits: a person using Save Point on a plain folder of documents, who sees a git error with no hint about `--doc`.
- Verify: `scripts/test-repo-id.sh` gets a case run in an empty temp directory: exit 1, one stderr line that mentions `--doc`. Existing id cases give identical output.
- Size: small. Status: done (dev, see CHANGELOG). 1 new case group in `scripts/test-repo-id.sh`. On the old script it failed with exit 128.

### 23. Stats script must not report zeros for a missing directory
- Change: `stats.sh` exits 1 with a plain error when its argument is not a directory.
- Benefits: anyone reading the question HUD, whose lifetime numbers must not contradict the state files.
- Verify: `scripts/test-stats.sh` runs it on a missing path and expects exit 1, an empty stdout and a message. It failed on the old script.
- Size: small. Status: done (dev, see CHANGELOG).

### 24. Pin the answer digest format with a test
- Change: add `scripts/test-hash-answer.sh` with fixed digests for `hash-answer.sh`, and run it in CI. No script changed.
- Benefits: the owner running the study, and anyone who stores `answer_sha256`. A silent change to the canonical form would make old digests fail to match new ones.
- Verify: the test passes on the current script (12 checks) and fails when the `>` marker rule is removed from the script.
- Size: small. Status: done (dev, see CHANGELOG).
### 25. daily_limit 0 must mean no unsolicited prompts
- Change: `check-due.sh` exits quietly when `daily_limit` is 0. Test added in `scripts/test-reschedule.sh`.
- Benefits: a person or team admin who sets `daily_limit: 0` to turn interruptions off (`docs/teams.md` lists the setting). Before, one nudge still came each day.
- Verify: the new case fails on the old script (exit 1, nudge printed) and passes on the new one.
- Size: small. Status: done (dev, see CHANGELOG).

### 26. Test the source hash and snapshot script
- Change: add `scripts/test-hash-source.sh` and run it in CI. `hash-source.sh` had no test. The run 22 audit tried it by hand: digests, snapshots, modes and errors all behaved correctly. No script changed.
- Benefits: the owner running the study, and anyone who stores `source_sha256` or relies on a snapshot holding the exact bytes an answer was right for in a document workspace.
- Verify: the test passes on the current script (10 check groups). It fails when `chmod 700` is removed from the script, and when the file check before `mkdir` is removed. Removing the "snapshot exists" check does not fail it, because rewriting identical bytes is harmless.
- Size: small. Status: done (dev, see CHANGELOG).

### 27. Snapshot reuse trusts a file by name (open question, no change yet)
- Change: if a file named by a digest already exists in the snapshot directory, `hash-source.sh` keeps it without checking its bytes. A hand-edited or damaged snapshot stays and is later read as the text an answer was right for. Decide whether to re-hash an existing copy and replace it on mismatch. This touches how study evidence is stored, so it waits for the owner.
- Benefits: the study analyst, who relies on snapshots being what their name says.
- Verify: a test that damages a snapshot, runs the script, and expects the copy to match its name again.
- Size: small. Status: blocked on the owner (Needs the owner 7).

### 28. questions_per_interruption 0 must mean no unsolicited prompts
- Change: `check-due.sh` exits quietly when `questions_per_interruption` is 0. It used to nudge with "offer at most 0 question(s)", which contradicts itself. Also added tests for branches that had none: `manual_only`, flow mode (on and expired), the minimum gap, and `cross_repo_recall: off`.
- Benefits: a team admin or person who sets the value to 0 to stop interruptions, and anyone relying on those quiet rules, which no test covered.
- Verify: the new 0 case fails on the old script (nudge printed) and passes on the new one. `scripts/test-reschedule.sh` now has 9 more cases of these rules; only the 0 case failed on the old script.
- Size: small. Status: done (dev, see CHANGELOG).

### 29. A last prompt in the future must not mute the recall hook
- Change: `check-due.sh` treats a `last_prompt_at` later than now as unset. Before, a value from a wrong clock (for example year 2999) kept the hook silent until that date. The daily cap still applies. Test added in `scripts/test-reschedule.sh`.
- Benefits: a person whose machine clock was wrong once, or a team whose shared state came from a skewed machine. They would otherwise lose nudges with no sign why.
- Verify: the new future case fails on the old script (no nudge) and passes on the new one. A just-now value still stays quiet.
- Size: small. Status: done (dev, see CHANGELOG).

### 30. Recall hook must read quoted and commented profile values
- Change: `check-due.sh` read `interruption_style: "manual_only"` or `daily_limit: 0 # none` as unknown values, so the opt-out was ignored and the hook still nudged. It now drops one pair of surrounding quotes and a trailing ` # comment` from profile, scheduler and recall values. Found in the run 24 audit. Names such as `repository_name` are read as before.
- Benefits: a person or team admin who hand-edits `profile.md` the way YAML allows, and who would otherwise keep getting prompts they turned off.
- Verify: `scripts/test-reschedule.sh` has 9 new checks. The first fails on the old script. Bare values behave as before.
- Size: small. Status: done (dev, see CHANGELOG).

### 31. Recall hook must read an unknown interruption_style as an opt-out
- Change: `interruption_style: manual-only` (hyphen), `off` or any other value that is not `natural_boundaries` was treated as the default, so the hook kept nudging. Now only an empty value or `natural_boundaries` allows nudges. The two documented values behave as before. Found in the run 25 audit.
- Benefits: a person or team admin who hand-edits `profile.md`, makes a small typo while turning prompts off, and would otherwise keep getting them.
- Verify: `scripts/test-reschedule.sh` has 7 new checks. The first fails on the old script. Values `natural_boundaries` (bare and quoted) and empty still nudge.
- Size: small. Status: done (dev, see CHANGELOG).

### 32. Recall hook must read an unknown cross_repo_recall as off
- Change: `check-due.sh` only kept other repositories out for the exact text `off`. `false`, `no`, `OFF` or a typo let the hook name another repository in the nudge. Now only an empty value or `on` (any case) allows it. Found in the run 26 audit. Same rule as item 31.
- Benefits: a consultant who isolates client repositories, and whose hand edit had a typo. The nudge names the other repository, which can leak a client's project name.
- Verify: `scripts/test-reschedule.sh` has 11 new checks. The first fails on the old script. `on`, `On`, `ON`, `"on"` and empty still nudge.
- Size: small. Status: done (dev, see CHANGELOG).

### 33. Stats script drops a heading that ends in an HTML comment
- Change: `stats.sh` skips any line holding `-->`, so `## q1 — solid @ date <!-- note -->` is not counted. Found in the run 26 audit. No known writer produces such a heading, so only fix it if one does. Verify with a fixture that counts the heading.
- Benefits: someone who annotates headings by hand.
- Size: small. Status: done (dev, see CHANGELOG). Comment state is now updated after a line is counted, and complete `<!-- -->` pairs are removed first. Check added to `scripts/test-stats.sh`; the old script gave closes 1 on that fixture, not 3.

### 34. Custom persona length must count characters in the C locale
- Change: `check-persona.sh` counted length with `wc -m`, which counts bytes in the C locale. A 150 character description in French or Japanese was refused as "300 characters" when `LANG` is unset. Now it drops UTF-8 continuation bytes and counts the rest, so the 200 character limit holds in any locale. Found in the run 27 audit.
- Benefits: a non-English speaker setting a custom persona through an agent or hook, where no locale is set.
- Verify: `scripts/test-persona.sh` accepts 200 and refuses 201 accented characters under `LC_ALL=C` and `C.UTF-8`. The C case fails on the old script (4 checks added).
- Size: small. Status: done (dev, see CHANGELOG).

### 35. Installer must refuse arguments after the host
- Change: `install.sh` read only the first non-option argument, so `./install.sh claude --dry-run` ignored the flag and wrote a real install, and `./install.sh --uninstall claude --bogus` uninstalled. Any argument after the host is now refused with `unexpected argument`, before anything is written. Options before the host work as before. Found in the run 28 audit.
- Benefits: an IT reviewer who adds `--dry-run` at the end of the line to look before approving, and who got a real install on a managed machine.
- Verify: `scripts/test-install.sh` has 14 new checks (103 total). 14 fail on the old installer, including a trailing `--dry-run` that wrote files.
- Size: small. Status: done (dev, see CHANGELOG).

### 36. Stats script must read a field with a trailing note
- Change: `stats.sh` counted `- stage: 2 # note` as no stage and `- last_quality: solid # note` as a quality named `note`. The recall hook already reads such hand edits (item 30). Now `stats.sh` drops a trailing ` # note` from recall.md fields. Headings are untouched. Files without notes give the same output as before.
- Benefits: a person who annotates `recall.md` by hand and reads the HUD totals.
- Verify: `scripts/test-stats.sh` has a case. On the old script it failed with `missing 'stage2: 1'`.
- Size: small. Status: done (dev, see CHANGELOG).

### 37. Broken relative links in Markdown fail CI
- Change: `scripts/check-links.sh` fails when a relative link in a tracked Markdown file points at a path that does not exist. CI runs `scripts/test-check-links.sh`, which also checks the real repository. Anchors and web links are not checked. Found in the run 31 audit, which checked the docs by hand: none were broken today.
- Benefits: a new person following the README and docs, and a maintainer who renames or moves a file.
- Verify: `scripts/test-check-links.sh` passes (6 checks), and a broken link in the README makes `check-links.sh` exit 1 with `BROKEN README.md -> ...`.
- Size: small. Status: done (dev, see CHANGELOG).

### 38. Recall hook and a non-numeric daily_limit (open question, no change yet)
- Change: `daily_limit: off`, `none` or `no` is read as the default 3, so the hook still nudges, and so does `-1`. Items 31 and 32 read a near miss as an opt-out for `interruption_style` and `cross_repo_recall`. Numbers are different, because `-1` or `none` could also mean no cap. Decide what a non-numeric limit means, document it in `profile.md`, then test it. Found in the run 31 audit.
- Benefits: a person or team admin who types a word to turn interruptions off.
- Verify: `scripts/test-reschedule.sh` cases for `off`, `none`, `no` and `-1` that match the decision.
- Size: small. Status: blocked on the owner (Needs the owner 8).

### 39. Pin the recall hook output as valid JSON
- Change: `scripts/test-reschedule.sh` feeds the hook seven repository names (quotes, backslashes, `</script>`, UTF-8, control bytes, JSON text) and parses each output with `python3`. An existing check covered only one odd name by string match. Found in the run 32 audit, which looked for untested output paths. No skill script changed.
- Benefits: anyone with the hook installed, since the hook runs on every prompt and bad JSON there is seen on every prompt.
- Verify: `sh scripts/test-reschedule.sh` prints `hook JSON: 7 names parsed`. Removing the name escaping in `check-due.sh` fails the suite (the older string check fires first).
- Size: small. Status: done (dev, see CHANGELOG).

### 40. Answer digest script gives a plain error for a bad path
- Change: `hash-answer.sh` given a missing file or a directory printed a shell message (`hash-answer.sh: 13: cannot open ...` or `sed: read error`) and exited 2 or 4. Now it prints `hash-answer.sh: not a file: <path>` and exits 1, as `derive-repo-id.sh` and `hash-source.sh` do. The digest of a real file or stdin is unchanged. Found in the run 33 audit by feeding each script a bad path.
- Benefits: an agent or person who mistypes the answer file path. The skill runs this script when it records an answer, so a clear one line error is what the agent reads.
- Verify: `sh scripts/test-hash-answer.sh` prints `18 checks passed`. On the old script the new check fails with `exit 2, want 1`.
- Size: small. Status: done (dev, see CHANGELOG).

### 41. Recall hook must survive a number with a leading zero
- Change: `check-due.sh` exited 2 on `minimum_gap: 08m` (or `09m`, `008h`). Dash reads `08` as a bad octal number in `$(( ))`. Exit 2 blocks the person's prompt in Claude Code. `digits_or` now drops leading zeros, so `08m` is 8 minutes. Numbers without a leading zero behave as before. Found in the run 34 audit by feeding the hook odd hand-edited values.
- Benefits: anyone who hand-edits `profile.md` and pads a number, and so would otherwise find every prompt blocked.
- Verify: `sh scripts/test-reschedule.sh` runs 9 new checks. On the old script the first fails with `check-due exit`.
- Size: small. Status: done (dev, see CHANGELOG).

### 42. MCP server must fail at start on a wrong skill folder
- Change: with a wrong `SAVE_POINT_SKILL_DIR`, or a build moved away from the checkout, the server started and then answered every client with `Internal server error`. The cause was only on stderr, which many hosts hide. `src/index.ts` now checks for `SKILL.md` first. If it is missing, the server prints one line naming the folder and the variable, and exits 1. A good folder behaves as before. Found in the run 35 audit by starting the server with a bad path.
- Benefits: an admin who sets up the MCP server for a team and mistypes a path, and would otherwise see an unexplained error.
- Verify: `cd mcp-server && npm test` runs 3 new tests in `test/startup.test.ts`. With the old `index.ts`, 2 of them fail.
- Size: small. Status: done (dev, see CHANGELOG).

### 43. Recall hook must read the minimum_gap unit in any case
- Change: `check-due.sh` read `minimum_gap: 3H` or `90M` as the 90 minute default, because only lowercase `m` and `h` matched. A person who asked for a longer gap got nudges sooner. It now lowercases the value and drops spaces first. Lowercase values and unreadable values behave as before. Found in the run 36 audit by trying capital units.
- Benefits: a person or team admin who hand-edits `profile.md` to space prompts out, and would otherwise get more of them than they set.
- Verify: `sh scripts/test-reschedule.sh` runs 9 new checks. On the old script the first fails with `not quiet: minimum_gap 3H`.
- Size: small. Status: done (dev, see CHANGELOG).

### 44. Stats script must read a quoted field value
- Change: `stats.sh` counted `- stage: "2"` as no stage and `- last_quality: "solid"` as a quality named `"solid"`. The recall hook already reads quoted hand edits (item 30). Now `stats.sh` drops one pair of surrounding quotes. Files without quotes give the same output.
- Who benefits: anyone who hand edits recall.md, and the question HUD numbers they see.
- Verify: `sh scripts/test-stats.sh`. The old script failed the new check group.
- Size: small. Status: done (dev, see CHANGELOG).

### 45. Recall hook must read state files that start with a byte-order mark
- Change: `check-due.sh` did not see the opening `---` of a file that began with a byte-order mark, so every setting read as missing. A `manual_only` opt-out or `daily_limit: 0` was ignored and the hook still nudged. Now the mark is dropped before the fence is read. Files without a mark give the same output.
- Who benefits: anyone who edits `profile.md` or `scheduler.md` in Windows Notepad or another editor that adds a mark, and who turned nudges off.
- Verify: `sh scripts/test-reschedule.sh`. 4 new checks. The old script failed the first one (it nudged with `manual_only` set).
- Size: small. Status: done (dev, see CHANGELOG).

### 46. Scripts that are run directly must keep their executable bit
- Change: `scripts/check-modes.sh` fails when a tracked `save-point/scripts/*.sh` or `install.sh` is not mode 100755 in git. CI runs `scripts/test-check-modes.sh`. The recall hook runs `check-due.sh` by path, so a lost bit means a "permission denied" error on every prompt. Found in the run 39 audit. All 8 files are correct today.
- Who benefits: anyone with the hook installed, and a contributor who edits a script on Windows or through a tool that drops the bit.
- Verify: `sh scripts/test-check-modes.sh` runs 5 checks. Clearing the bit on `check-due.sh` or `install.sh` in a fixture makes `check-modes.sh` exit 1.
- Size: small. Status: done (dev, see CHANGELOG).

### 47. Identity and digest scripts must refuse extra arguments
- Change: `derive-repo-id.sh`, `hash-answer.sh` and `stats.sh` ignore arguments after the first. `derive-repo-id.sh /a /b` prints the id of `/a` and exits 0. `hash-answer.sh a b` hashes only `a`. `stats.sh dir1 dir2` reports only `dir1`. Each should print one usage line and exit 1 when given more than it takes, as `install.sh` does after item 35. Output for correct calls must not change. Found in the run 40 audit by passing two paths to each script.
- Who benefits: an agent or person who passes two paths by mistake. The repository id keys every record, so a silent wrong id sends answers to the wrong folder. A wrong digest or HUD would look right.
- Verify: new cases in `scripts/test-repo-id.sh`, `scripts/test-hash-answer.sh` and `scripts/test-stats.sh`: exit 1, empty stdout, one stderr line. They fail on the current scripts (exit 0 today). Existing cases give identical output.
- Size: small. Status: done (dev, see CHANGELOG). Each new case failed on the old scripts (exit 0) and passes now.

### 48. Recall hook must show a hand-edited repository name without its quotes or note
- Change: `check-due.sh` read `repository_name` raw, so `repository_name: "acme"  # client` appeared in the nudge as `("acme"  # client)`. Every other setting already drops one pair of quotes and a trailing note. Read the name the same way. Found in the run 42 audit by writing such a file and running the hook.
- Who benefits: a person who edits `recall.md` by hand. The nudge goes into the agent's context on every prompt, so stray text there is noise and confuses the repository name.
- Verify: a new case in `scripts/test-reschedule.sh` checks the nudge ends with `acme)` and has no quote or note. It fails on the old script and passes now. The JSON validity cases are unchanged.
- Size: small. Status: done (dev, see CHANGELOG).

### 49. Recall nudge must stay short when many repositories are due
- Change: `check-due.sh` named every due repository in the nudge. With 60 due repositories the line was about 1.9 KB, and it is added to the agent's context on every prompt until questions are delivered. The nudge now names the first 5 and adds `, and N more`. The count in front is unchanged. Found in the run 44 audit by creating 60 due repositories and running the hook.
- Who benefits: a consultant or team member with many repositories, who would pay that cost on every prompt.
- Verify: a new case in `scripts/test-reschedule.sh` checks 60 due repositories give `, and 55 more)` and a line under 600 bytes, and 5 due repositories name all 5. The new case fails on the old script. It does not change recall.md, scheduling or delivery.
- Size: small. Status: done (dev, see CHANGELOG).

### 50. Recall hook output must be valid UTF-8
- Change: `check-due.sh` passed a `repository_name` with invalid UTF-8 bytes (for example a stray `\377`) into the hook JSON, so the output could not be decoded. Names now go through `iconv -c`, or keep printable ASCII when `iconv` is missing. Found in the run 45 audit by writing such a name and decoding the hook output.
- Who benefits: a person who edits `recall.md` in a non-UTF-8 editor. The hook runs on every prompt, so one bad byte would be seen on every prompt.
- Verify: `sh scripts/test-reschedule.sh` prints `hook JSON: 8 names parsed`. On the old script the new case fails with `invalid start byte`. The no-iconv path was tried by hand with a PATH that lacks it.
- Size: small. Status: done (dev, see CHANGELOG).

### 51. Installer must not delete the working install when the copy fails
- Change: `install.sh` removed the old install, then copied the new one. If the copy failed (full disk, bad permissions), the skill was gone, the recall hook still pointed at a missing script, and the installer carried on and printed success because `set -e` does not apply inside its `&&` chain. It now copies to a staging folder beside the old install, removes the maintainer folders there, and swaps only when that is complete. On failure it removes the stage, prints one error, exits 1, and leaves the old install. Found in a fresh audit by reading the installer.
- Who benefits: a person upgrading Save Point on a nearly full disk, and an admin rolling out an upgrade across machines who would otherwise find some with no skill.
- Verify: new cases in `scripts/test-install.sh` put a failing `cp` first in PATH. They check a nonzero exit, the old install and a marker file kept, the error text, no stage folder left, and a clean reinstall afterwards. The four failure cases fail on the old script. Fresh install, reinstall, dry run and uninstall cases are unchanged.
- Size: small. Status: done (dev, see CHANGELOG). The swap itself is two commands, so a crash between them can still leave no install. That window is tiny and a rerun fixes it.

### 52. Stats script with no argument must print one usage line and exit 1
- Change: `save-point/scripts/stats.sh` with no argument prints `stats.sh: 10: 1: usage: stats.sh <state-repo-dir>` (a shell error with a file and line number) and exits 2. Every other script uses one usage line and exit 1. Change the arity check from `-le 1` to `-eq 1` and drop the `${1:?}` form. Output for correct calls must not change. Found in a fresh audit by running each script with no arguments.
- Who benefits: an agent or person who calls the stats script before it has a repository directory. The shell noise reads like a crash, and exit 2 differs from the other scripts, so a wrapper that treats 1 as "usage" would miss it.
- Verify: a new case in `scripts/test-stats.sh`: no arguments gives exit 1, empty stdout, one stderr line that starts with `usage: stats.sh`. It fails on the current script (exit 2, message starts with the script path). Existing cases give identical output.
- Size: small. Status: done (dev, see CHANGELOG). 1 new case group in `scripts/test-stats.sh`. On the old script it failed with exit 2.

### 53. State which platforms Save Point supports and what it needs
- Change: add a short "Requirements and platforms" section to `docs/quickstart.md` and link it from the README. List what the scripts call: a POSIX `sh`, `awk`, `sed`, `date`, `sha256sum` or `shasum`, `git` (repository id), `python3` (installer hook merge only), `iconv` (optional), and Node 20 or newer (MCP server only). Say what is tested: Linux, by CI on ubuntu. Say what is written for but not tested: macOS (the scripts have `date -j` and `shasum` branches). Say Windows is untested and not supported except where the person runs the agent inside WSL, which is also untested. State no claim CI does not back.
- Who benefits: an engineer at a company who must tell their team whether it runs on their laptops before installing it. Today no document says, and a Windows user finds out when the hook errors.
- Verify: a CI step that fails if the section is missing or if a tool the doc lists is not used by any script (grep over `install.sh`, `save-point/scripts/` and `hooks/`), and a check that every external command those scripts call appears in the list. The step must be shown to fail on a doc with a tool removed.
- Size: small. Status: done (dev, see CHANGELOG). `scripts/check-requirements.sh` and 7 cases in `scripts/test-check-requirements.sh`, run as one CI step. Each broken copy (tool removed from the doc, an unused tool listed, a script that calls an unlisted tool, section missing, no Windows line) fails. The call check scans a fixed list of common command names, so a command outside that list is not caught.

### 54. Update MCP server dependencies with known advisories
- Change: `npm audit --omit=dev` reported 2 high severity findings: `@modelcontextprotocol/server` 2.0.0 (four advisories, all in its HTTP transport and bearer auth) and `zod` 4.4.3 (memory use on oversized collections). Found in the run 54 audit. Pinned exact versions moved to `@modelcontextprotocol/server` 2.4.0, `@modelcontextprotocol/client` 2.4.0 (dev) and `zod` 4.6.7. The Save Point server uses stdio only, so the HTTP findings likely did not apply here, but a company scanner would flag them.
- Benefits: a security reviewer at a company who runs `npm audit` before approving the server.
- Verify: `npm audit` reports 0 vulnerabilities, `npm run check` passes, and all 13 tests pass. Node 20 is checked by the `mcp-node20` CI job.
- Size: small. Status: done (dev, see CHANGELOG). Not done: a CI step that runs `npm audit`. It needs the network and would fail unrelated pull requests when a new advisory appears, so it is a call for the owner (Needs the owner 10).

### 55. README must not contradict the eval results or miscount scenarios

- What to change: the README said "No pass rates are published yet" while `eval/RESULTS.md` held a recorded 15 of 15 run. Fix the sentence and add a CI check that the scenario count agrees across the README, `eval/README.md` and `eval/scenarios`, and that the README does not deny published results.
- Who benefits: an engineer at a company who reads the README first and then finds a results table that says the opposite. The README is where trust is decided.
- How to verify: `sh scripts/test-check-eval-claims.sh`. Five broken fixtures fail and the repository passes. Before the README fix the check failed on this repository.
- Size: small. Status: done (dev, see CHANGELOG). The check only compares counts and one phrase. It cannot judge other claims.

### 56. Custom persona must be valid UTF-8
- What to change: `check-persona.sh` accepted bytes that are not UTF-8 in a custom description (for example `\377`) and printed them into the value stored in `profile.md`. It now refuses them with `invalid persona: a custom description is valid UTF-8 text` when `iconv` is present. Valid text, including accented and Japanese text, is unchanged. Found in the run 55 audit by feeding the script odd bytes.
- Who benefits: a person who sets a custom persona from a non-UTF-8 terminal or editor. The persona is copied into the agent's context, so broken bytes there are noise on every session.
- How to verify: `sh scripts/test-persona.sh`. The new case fails on the old script (`FAIL invalid UTF-8 accepted`) and passes now. Without `iconv` the check is skipped, as in `check-due.sh`.
- Size: small. Status: done (dev, see CHANGELOG).

### 57. Installer must give a plain error when HOME is unset
- What to change: `install.sh` used `${HOME:?...}` at the top, so with `HOME` unset it printed `install.sh: 11: HOME: HOME must be set` and exited 2, and `--help` failed too. Check after the options are read, print one plain line, exit 1. Found in the run 57 audit by running the installer with `env -u HOME`.
- Who benefits: an IT admin who runs the installer from a service account or a minimal container, and anyone who runs `--help` first.
- How to verify: `sh scripts/test-install.sh` runs 124 checks. 10 fail on the old installer (exit 2, shell noise, `--help` failing).
- Size: small. Status: done (dev, see CHANGELOG).

### 58. derive-repo-id.sh must refuse an empty directory argument
- What to change: `derive-repo-id.sh ""` read the empty string as the current directory and printed that repository's ID. A caller with an unset variable would file state under the wrong repository. It now prints one usage line and exits 1. No argument still means the current directory. Found in the run 58 audit by probing scripts with empty arguments.
- Who benefits: anyone whose agent or wrapper script builds the call from a variable, and so a client whose repositories must stay separate.
- How to verify: `sh scripts/test-repo-id.sh`. The new group fails on the old script (exit 0, an ID on stdout).
- Size: small. Status: done (dev, see CHANGELOG).

### 59. hash-source.sh must check that each file is readable
- What to change: `hash-source.sh` checks `[ -f ]` for each file but not `[ -r ]`. `hash-answer.sh` has both (item 40). By reading the code, a file that exists but cannot be read would stop the script with a raw shell error (`cannot open`) and a nonzero status that is not 1. Lines for earlier files would already be printed, and with `--snapshot` earlier files would already be copied. Add a `[ -r ]` check to the first loop so the script fails before any output or copy, with `error: cannot read: <path>` and exit 1. Output for readable files must not change.
- Who benefits: an agent or person hashing the files an answer rests on in a document workspace. A half finished run could leave digests and snapshots for only some files, and the error text would read like a crash.
- How to verify: a case in `scripts/test-hash-source.sh` with a mode 000 file in a temp directory: exit 1, empty stdout, no snapshot written, one stderr line. It must run as a non-root user, because root can read any file, so the case should skip with a printed note when `id -u` is 0. Not reproduced yet: this audit ran as root and could not drop privileges, so the defect is from reading the code, not from a failing run.
- Size: small. Status: done (dev, see CHANGELOG). The check is in the first loop, so nothing is printed or copied before the error. The test runs as user 65534 through `setpriv` when run as root, and skips with a note if that is not possible. It failed on the old script (printed a digest for the readable file) and passes now.

### 60. Recall hook must read only ISO timestamps
- What to change: `check-due.sh` passes `flow_until`, `last_prompt_at` and `next_due_at` to GNU `date -d`, which accepts words and loose numbers. Found in the run 61 audit by running the hook. `flow_until: tomorrow` silenced the hook for a due repository. `next_due_at: yesterday` made a repository due. `last_prompt_at: 5` read as 5 o'clock today. The skill writes `YYYY-MM-DDTHH:MM:SSZ` only. Make `iso_to_epoch` return 0 for any value that does not match that shape, as it already does for a value `date` cannot parse. Valid timestamps give the same output.
- Who benefits: a person who hand-edits `scheduler.md` or `recall.md` and types a word. The result today depends on the `date` flavour, and macOS `date -j` reads the same file differently from Linux. The hook runs on every prompt.
- How to verify: new cases in `scripts/test-reschedule.sh` for `tomorrow`, `yesterday`, `5` and `2026-11-30` (date only). The first fails on the current script (`tomorrow` mutes the hook). Valid ISO values in existing cases are unchanged. A date-only value changes from a read value to 0, so check that no existing case or doc writes one.
- Size: small. Status: done (dev, see CHANGELOG). `iso_to_epoch` accepts only `YYYY-MM-DDTHH:MM:SSZ`. 15 new checks in `scripts/test-reschedule.sh`. On the old script the first new check failed (`tomorrow` muted the hook). No existing case or doc writes a date-only value.

### 61. Stats script counts skipped and deferred entries as closes (open question, no change yet)
- What to change: `stats.sh` counts every heading status except `open`, `pending-evaluation` and `amended` as a close, so `skipped` and `deferred` entries raise `closes` and the HUD line `N closes`. SKILL.md says a skip or defer "ends work without a close". Found in the run 61 audit by feeding the script one entry of each status (`closes: 4`, with 1 skipped and 1 deferred). Decide whether `closes` should leave them out and report them on their own lines, and what the HUD should say. This changes a number shown to people and read by the study, so it waits for the owner.
- Who benefits: a person who reads the HUD, and the study analyst who compares counts across versions.
- How to verify: a `scripts/test-stats.sh` case with one entry of each status that matches the decision.
- Size: small. Status: blocked on the owner (Needs the owner 11).

### 62. hash-source.sh must not change the mode of an existing snapshot folder
- What to change: `hash-source.sh --snapshot <dir>` ran `chmod 700` on `<dir>` even when it already existed. `--snapshot .` set the current folder to 700. Found in the run 62 audit by passing `.` as the folder. Now only a folder the script creates is set to 700.
- Who benefits: an agent or person who passes the wrong folder, such as a project root or a shared folder, and would otherwise lock other users out of it.
- How to verify: `sh scripts/test-hash-source.sh` (12 check groups). The new group fails on the old script (`existing snapshot dir mode changed`).
- Size: small. Status: done (dev, see CHANGELOG). An existing snapshot folder with loose permissions is now left as it is. The skill creates its folders under `~/.save-point` as 0700, so this only matters for a folder made by hand.

### 63. CI must check the plugin install path
- What to change: add `scripts/check-plugin.sh` and a test. It checks that `.claude-plugin/plugin.json`, `marketplace.json` and `hooks/hooks.json` are valid JSON, that each `skills` path in `marketplace.json` holds a `SKILL.md`, that the script named in `hooks/hooks.json` exists under `save-point/scripts/` and is executable, and that the marketplace and plugin names match. The test breaks each of these in a temp copy and expects a failure. Found in the run 63 audit: CI checks the plugin version number and the hook quoting in `install.sh`, but nothing reads these three files as a whole. A comma error or a renamed script would pass CI and break `/plugin install`.
- Who benefits: anyone who installs through the plugin marketplace, and the owner at promotion time.
- How to verify: `sh scripts/test-check-plugin.sh` passes on the repo and fails on each broken copy. The new CI step runs both scripts.
- Size: small. Status: done (dev, see CHANGELOG). 11 checks in `scripts/test-check-plugin.sh`. The check needs python3, which is present on CI runners; it is not a runtime need.

### 64. Installer should print its version without installing
- What to change: `install.sh --version` should print the version of the source it would install (the value `--dry-run` already reads from `.claude-plugin/plugin.json`) and exit 0. Today it prints `unknown host: --version (use claude, codex, goose, or all)` and exits 1. Found in the run 64 audit by running the installer as a new user with each common flag. `--help` and `--dry-run` are unchanged.
- Who benefits: an admin who downloads `install.sh` and wants to confirm which version it is before running it on a team's machines, and a new person who types `--version` first.
- How to verify: a new case in `scripts/test-install.sh`: `--version` prints one line holding the plugin.json version, exits 0, and writes nothing under HOME. It fails on the current script (exit 1). The usage text in `--help` and `docs/teams.md` name the flag.
- Size: small. Status: done (dev, see CHANGELOG). 7 new checks in `scripts/test-install.sh` (131 total); 4 of them fail on the old installer. It reads the checkout beside the script, so a piped install with no checkout gets a plain error.

### 65. MCP skill digests must hash file bytes, not decoded text
- What to change: `mcp-server/src/skill-catalog.ts` reads each skill file as a UTF-8 string and hashes `Buffer.from(content, "utf8")`. A byte that is not valid UTF-8 becomes U+FFFD, so the published `sha256:` digest is not the digest of the file on disk. Reproduced with node: bytes `61 ff 62` give `01ce0241...` as a file and `05087813...` through the string. Read the file as a Buffer, hash the Buffer, and decode it for the resource text separately. Every file in the skill today is plain text, so published digests do not change.
- Who benefits: a security reviewer who checks the published digests against the files with `sha256sum`, and a maintainer who ever adds a non-text asset to the skill folder.
- How to verify: a new test in `mcp-server/test/catalog.test.ts` that points the server at a temp skill folder holding a file with an invalid byte and compares the listed digest with `createHash` over the raw bytes. It fails on the current code. The existing 13 tests still pass, and the digests of the real skill files are the same before and after.
- Size: small. Status: done (dev, see CHANGELOG). New test in `mcp-server/test/catalog.test.ts` (14 tests total). It failed on the old code and passes now. Digests of the real skill files are unchanged, since the existing test still matches them.

### 66. CI workflow must limit its token to read access
- What to change: `.github/workflows/ci.yml` had no `permissions:` block, so the job token got the repository default, which can include write access. CI only reads the checkout. Add `permissions: contents: read` at the top of the workflow, and add `scripts/check-workflow-permissions.sh` with a test that fails when a workflow has no top-level block or grants a write scope. Found in a fresh audit by reading the workflow as a company security reviewer would.
- Who benefits: a security reviewer who checks the pipeline of a tool they are asked to approve, and the owner, since a change to a dependency or action could otherwise act with write access to the repository.
- How to verify: `sh scripts/test-check-workflow-permissions.sh` runs 7 checks. The repository case failed before the workflow change (`NO PERMISSIONS BLOCK`) and passes now. The pull request CI run shows the block is accepted.
- Size: small. Status: done (dev, see CHANGELOG). Not done: pinning actions to commit SHAs (Needs the owner 13).

### 67. Eval coverage for the interruptions controls
- Change: add scenario `s16-interruptions-off`. `/save-point interruptions off` must store `manual_only`, and `interruptions on` must restore `natural_boundaries`, with other profile settings and the repository untouched. Found in the run 67 audit: the eval had no scenario for any user control except intervals and persona.
- Who benefits: a team lead who tells engineers they can silence prompts with one command. The command is now measured, not only described.
- Verify: `sh eval/run.sh s16-interruptions-off` and `sh scripts/check-eval-claims.sh`.
- Size: small. Status: done (dev). One run, 1 of 1 passed on the default model. Not yet recorded in `eval/RESULTS.md`, and not run on other models. Other controls with no scenario: `snooze`, `settings`, `repetition`.

### 68. CONTRIBUTING.md points contributors the wrong way
- What to change: `CONTRIBUTING.md` never says to branch from `dev` and open the pull request against `dev`, and it never names `AGENTS.md`. A new contributor who follows it opens a pull request against the default branch. The Checks section also names 4 of the 14 `scripts/test-*.sh` files. Rewrite the section so it names `AGENTS.md`, the `dev` branch rule, and every test script. Add `scripts/check-contributing.sh` (with a test) that fails CI when `CONTRIBUTING.md` lacks `AGENTS.md` or `dev`, or omits any `scripts/test-*.sh` file. Found in the run 68 audit by reading the repository as an outside contributor would.
- Who benefits: an engineer at a company who wants to send a fix, and the owner, who would otherwise get pull requests aimed at `main` that break the two-track rule.
- How to verify: `sh scripts/test-check-contributing.sh` fails on today's `CONTRIBUTING.md` (14 scripts exist, the file names a few) and passes after the rewrite. The CI run shows the new step.
- Size: small. Status: done (dev, see CHANGELOG). 7 checks in `scripts/test-check-contributing.sh`; the repository case failed on the old file (it named 4 of 15 test scripts, there are now 15 with the new one). The check matches script names, so a new `scripts/test-*.sh` must be added to `CONTRIBUTING.md`.

### 69. Installer cannot tell a script that the hook was not registered
- What to change: when `install.sh` cannot update `settings.json` safely (for example the file is not valid JSON, or `hooks` is not an object), it prints a note on stdout, then prints `done`, and exits 0. Reproduced in the run 69 audit with a settings file holding `{ not json` and one holding `{"hooks":[]}`. An engineer reading the screen sees the note, but a device-management script sees success. Add an opt-in flag `--require-hook` that exits 1 in that case, send the note to stderr, and document the flag in `docs/teams.md`. Default exit codes stay as they are, so no existing user sees a change.
- Who benefits: an IT admin who rolls Save Point out to many laptops with a script and needs a failure to show up in the rollout report.
- How to verify: new cases in `scripts/test-install.sh`: with `--require-hook` and an invalid settings file the exit status is 1 and the skill folder is still installed; without the flag the exit status stays 0. `sh -n install.sh` and the CI run pass.
- Size: small. Status: done (dev, see CHANGELOG). 19 new checks in `scripts/test-install.sh` (150 total); 8 of them fail on the old installer. Both bad files in the item exit 1 with the flag and 0 without. Covered: note on stderr, no `done` line, skill installed, settings bytes unchanged.

### 70. Shipped scripts must not use sed escapes that only GNU sed reads
- Change: `hash-answer.sh` used `sed 's/\r$//'` and `check-due.sh` used `[ \t]` inside a sed bracket. BSD sed on macOS does not read `\r` in a pattern, and reads `\t` inside `[...]` as a backslash or the letter t. The fix puts the real byte in a variable (`cr=$(printf '\r')`, `tab=$(printf '\t')`). A new check, `scripts/check-sed-escapes.sh`, fails CI if `install.sh` or a script in `save-point/scripts/` gives sed `\r \t \n \s \S \w \W \+ \? \|`. Found in the run 71 audit by reading the scripts for GNU-only syntax.
- Who benefits: a macOS user. On macOS the answer digest of an answer that ends in the letter r could differ from the one Linux gives, and a repository name ending in t could lose its last letter in the recall nudge. That is my reading of BSD sed, not something I ran, because no macOS machine is available here.
- Verify: `scripts/test-check-sed-escapes.sh` (25 checks). The real-repository check failed on the old scripts and passes now. Output on GNU sed is unchanged: the existing hash and hook tests still pass.
- Size: small. Status: done (dev, see CHANGELOG). Not verified on macOS (no BSD sed here). The check reads only lines that hold the word `sed`, so an expression continued on a line without it is not checked. It does not cover other GNU-only tools such as `sed -i` or `date -d`, which the scripts already guard.

### 71. Record eval scenario s16 in the results table
- What to change: `eval/RESULTS.md` has one full run (15 of 15) that came before s16 existed. The README says s16 passed once on its own, but no row or raw log holds that run. Run `sh eval/run.sh s16-interruptions-off` where a model command line tool exists, then add the row with `eval/record-results.sh`. Do not edit the table by hand. If no tool is available, leave the item open.
- Who benefits: an engineer at a company who reads the README claim and looks for the evidence, and finds none for the 16th scenario.
- How to verify: the new row names a raw log in `eval/results/` that matches it, and `sh scripts/test-record-results.sh` and `sh scripts/check-eval-claims.sh` pass.
- Size: small. Status: done (dev, see CHANGELOG). Run on 2026-11-29: s16 passed 1 of 1 on the default model. Row and raw log are in `eval/`. `test-record-results.sh` 8 of 8 and `check-eval-claims.sh` passed.

### 72. Eval scenarios for controls that have none
- What to change: the user controls `flow`, `resume`, `settings`, `repetition` and snooze ("later") have rules in `save-point/features/user-controls.feature` and `recall.feature`, but no scenario in `eval/scenarios/`. Add one scenario per control, in the style of s16. Each asserts only on state files: for `flow 4h`, `flow_until` is set and `resume` clears it; for `repetition intensive`, the profile value changes and nothing else does; for "later", `snoozed_until` is set from `default_snooze`. Do not change any assert in an existing scenario.
- Who benefits: a team lead who tells engineers they can pause prompts with `flow` or snooze them. Those commands are described, but not measured. The hook side of flow and snooze already has tests in `scripts/test-reschedule.sh`; the part the model writes does not.
- How to verify: `sh eval/run.sh <scenario>` for each new one, with counts, and `sh scripts/check-eval-claims.sh` once the scenario count in the README and `eval/README.md` is updated. Needs a model CLI, so it may be "not run" in some environments.
- Size: medium. Status: done (dev, see CHANGELOG). Done: `s17-flow-resume` and `s18-repetition-intensive`, and now `s19-snooze-later` (the "Later" choice sets `snoozed_until` to about now plus `default_snooze`; run 2026-11-29, 1 of 1 passed on the default model, recorded in `eval/RESULTS.md`). The earlier two also passed 2 of 2. Dropped: `settings`, which only prints. The decision is in item 74, so this item is closed.

### 74. Decide whether `settings` needs an eval scenario
- What to change: `/save-point settings` only prints the profile. A scenario could only assert on model wording, which the harness rules forbid except for leak checks. Either drop the remaining part of item 72, or add a scenario that asserts the profile file is unchanged after the command, which is weak but real. Decide, then close item 72.
- Who benefits: the next maintainer, who would otherwise spend a run on a check that proves little.
- How to verify: the decision is written here, and item 72 is marked done.
- Decision (run 2026-11-29): drop it. `settings` only prints the profile and writes nothing, so the only honest assert is "the profile file is unchanged". The profile can only change if the model writes to it, and the six other control scenarios already assert that the profile is untouched except for the one field each command sets. A scenario for `settings` would cost a model run each time and add almost no evidence. If a later change makes `settings` write state, add a scenario then.
- Size: small. Status: done (dev, see CHANGELOG). Docs only, no code changed.

### 76. Installer should accept more than one host in one command
- What to change: `./install.sh codex goose` stops with `unexpected argument: goose`. That refusal was added on purpose (item 28) so a flag after the host is not silently ignored. Let the installer take one or more host names (`claude`, `codex`, `goose`) after the options, and keep refusing anything that is not a host name. With no host it still installs for every host it finds. Applies to install, `--uninstall` and `--dry-run`. Do not change the single-host output.
- Who benefits: an admin who rolls Save Point out to a team that uses two of the three hosts, and wants one command and one exit status instead of a loop.
- Verify: new cases in `scripts/test-install.sh`. `claude codex` installs both and exits 0. `claude bogus` writes nothing and exits 1. `claude --dry-run` is still refused. `--uninstall codex goose` removes both. Single-host cases give the same output as before.
- Size: small. Status: done (dev, see CHANGELOG). 15 new checks in `scripts/test-install.sh` (165 total). 10 of them fail on the old installer. One old case (`claude codex` must be refused) was replaced by the new rule. Every other refusal case is unchanged: a dash argument after a host, and `all --ref`.

### 79. README install section must say that more than one host can be named
- What to change: the README said "pick one" host. The installer takes one or more (item 76). Say so, with an example.
- Who benefits: an admin who reads only the README and would loop the installer once per host.
- How to verify: the README shows `./install.sh claude codex`, and `sh scripts/test-install.sh` still passes, which covers that command.
- Size: small. Status: done (dev, see CHANGELOG). Found in the item 77 audit note.

### 81. DEV-DIGEST.md is no longer a two minute read
- What to change: `DEV-DIGEST.md` has about 90 bullets in 126 lines, in no clear order. Sections such as "Decisions waiting for you" and "Next up" sit in the middle of the list, and audit-only notes are mixed with real changes. Rewrite it as a short summary grouped by kind (new options, fixes, CI and tests, docs), with counts, one line per group of related changes, and the decisions for the owner first. Keep every user visible change findable by its roadmap item number. Do not drop CHANGELOG.md entries. Add a rule to AGENTS.md or the digest header that new runs add one line to the right group and do not append audit-only passes.
- Who benefits: the owner, who has two minutes to decide whether to promote `dev` to `main`, and cannot find the behavior changes among audit notes.
- How to verify: the file is under 60 lines, every item that changes behavior (new flags, fixes) is named with its roadmap number, and the "Decisions" section comes first. A reader can list the behavior changes in two minutes.
- Size: small. Status: done (dev, see CHANGELOG). The digest is 62 lines (was 126), grouped, with decisions first.

### 82. Eval harness must check scenario names before it spends tokens
- What to change: `eval/run.sh` treated every argument as a scenario name and only found a bad one when it reached it. `./run.sh s01 s02 typo` ran two model sessions, then reported `passed=2/3`. `./run.sh --help` was read as a scenario name and ended in `FAIL` and `passed=0/1`. Now every name is checked first, an unknown name or option exits 2 with a usage line, and `--help` prints usage and exits 0 without needing `claude`. Valid runs are unchanged. Found in the run 82 audit by running the harness as a new contributor would.
- Who benefits: a contributor who runs a few scenarios before a pull request. Each scenario is a real multi-turn model session, so a typo at the end of the list cost the runs before it.
- How to verify: `sh scripts/test-eval-run-args.sh` runs 11 checks with a stub `claude`. On the old script 8 fail, including that the stub was called before the typo was found.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment: the change touches only argument handling, which the stub covers.

### 83. Issue templates and CONTRIBUTING must warn before a person pastes state files
- What to change: `.github/ISSUE_TEMPLATE/contract-violation.md` asks for a transcript and for entries from `~/.save-point/repositories/<id>/savepoint.md` or `recall.md`. `CONTRIBUTING.md` line 11 asks for "the transcript". `SKILL.md` says those files are "a map of each codebase's sensitive paths", and the issues are public. Neither file warns about this. Add a short notice to the template, the bug template and `CONTRIBUTING.md`: issues are public, remove paths, repository names, client names and answers you would not publish, and send a security problem through `SECURITY.md`. Add a line to `docs/security-and-privacy.md` that says the same. Add a check to `scripts/check-contributing.sh` (or a new check) that fails if the contract-violation template loses the notice. Found in the run 83 audit by reading the repository as a company engineer who has just hit a bug at work.
- Who benefits: an engineer at a company who files a war story from a work repository. Today the template asks for the exact material that exposes client or internal paths, with no hint to trim it beyond "sensitive details" in one comment line that is not rendered on GitHub.
- How to verify: the notice appears in the three files, and the new check fails on a copy of the template without it and passes on the repository. `sh scripts/test-check-contributing.sh` still passes.
- Size: small. Status: done (dev, see CHANGELOG). The notice reads "Issues here are public." It is in both templates, `CONTRIBUTING.md` and `docs/security-and-privacy.md`. `check-contributing.sh` fails if it is missing from `CONTRIBUTING.md` or any template. `test-check-contributing.sh` has 10 checks (3 new, and those 3 fail on the old check).

### 84. Recall hook reads only `Nm` and `Nh` for minimum_gap (open question, no change yet)
- What to change: `minimum_gap: 1h30m`, `2d`, `90` and `1.5h` are all read as the 90 minute default, and `profile.md` lists only `90m` as an example. Found in the 2026-11-30 audit by running the hook with `1h30m` and 100 minutes since the last prompt: the hook nudged, which a 2 hour gap would not. Decide whether to document the two legal forms in `profile.md`, accept more forms, or read an unknown form as no unsolicited prompts (as items 31 and 32 do). Then test it. Not changed here because it touches a scheduling default.
- Who benefits: a person or team admin who sets a longer gap in a natural way and gets more prompts than they asked for, with no message.
- How to verify: cases in `scripts/test-reschedule.sh` for `1h30m`, `2d`, `90` and `1.5h` that match the decision.
- Size: small. Status: blocked on the owner (Needs the owner 14).

### 85. Answer digest script must refuse an answer with no text
- What to change: `hash-answer.sh` given empty input printed `e3b0c442...` (the digest of nothing) and exited 0. If the step that feeds it fails and sends nothing, that digest would be stored as `answer_sha256`. Now it exits 1 with one plain line and no digest. Digests of real answers are unchanged. Found in the 2026-11-30 audit by piping nothing into each script.
- Who benefits: a person whose recorded answer is checked later. A stored digest of nothing would also match an answer later emptied by accident, so the tamper check would pass when it should not.
- How to verify: `sh scripts/test-hash-answer.sh` has 4 new checks (empty, only newlines, a bare marker, a marker with CRLF). They fail on the old script.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment. No scenario records an empty answer.

### 86. Recall hook must read a frontmatter fence with trailing spaces
- What to change: `check-due.sh` matched the fence line `---` exactly. A fence written as `--- ` or `---` plus a tab (editors add these) hid the whole frontmatter, so every setting read as missing. An `interruption_style: manual_only` or `daily_limit: 0` opt-out was ignored and the hook still nudged. The fence now allows trailing spaces and tabs. Found in the run after item 85 by trying hand-edit shapes not yet covered.
- Who benefits: a person who opted out of interruptions in `profile.md` and whose editor left a space after the fence.
- How to verify: `sh scripts/test-reschedule.sh` has 5 new checks (profile and scheduler, space, tab, CRLF). The first fails on the old script.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment. Not run on macOS (the awk pattern `[ \t]` is plain awk, already used elsewhere in the script). Left alone: a key with leading spaces, a different case, or a space before the colon is still read as missing. Those are different YAML keys or nesting, so reading them would be a guess.

### 88. Recall hook cost grows with the number of repositories (measured)
- What to change: `check-due.sh` runs on every prompt and starts about four processes per repository folder (a subshell, `awk`, `sed`, `date`), even when that repository is not due. Measured on 2026-11-30 on this Linux container with a fresh state folder of repositories that are not due: 10 repositories 0.08 s, 50 repositories 0.26 s, 100 repositories 0.50 s, and 400 due repositories 3.5 s, each run once. About 5 ms per repository: `date` about 1.5 ms, `awk` plus `sed` about 2.5 ms. Cut the per-repository work for a repository that is not due. ISO timestamps in the one accepted shape sort as text, so compare the value with the current UTC time as text and skip the `date` call and the `sed` pass. Read the name only for a due repository, as the script does now. Then say in `docs/security-and-privacy.md` or `docs/teams.md` that the hook reads every `recall.md` on each prompt, with the measured numbers. The nudge text, the five name limit and every quiet rule must not change.
- Who benefits: a consultant or team member with many repositories under `~/.save-point`, who pays this delay before every prompt, and an admin who must tell a team what the hook costs.
- How to verify: a timing case is flaky in CI, so verify by count instead: a test wraps `date` in a stub that counts calls and checks that 50 not-due repositories cause no `date` call per repository. All 25 existing scripts still pass, including every case in `scripts/test-reschedule.sh`, and the hook output is byte-identical for the same fixtures before and after. Report the new timings from the same fixture.
- Size: small. Status: done (dev, see CHANGELOG). Done: a repository that is not due now costs one `awk`; the value is cleaned in the shell and compared as digits, and only a value that looks due reaches the real date check. Same fixture, one run each before and after: 10 repositories 0.09 s to 0.05 s, 50 0.33 s to 0.15 s, 100 0.64 s to 0.23 s. Output was byte-identical on a 9 repository fixture (quoted, commented, padded, bad, word, year 0000 and 1969 values). Found in the 2026-11-30 audit by timing the hook with many repositories. Timings are one run on one machine, not a benchmark. Not run on macOS.

### 90. Test reschedule.sh against the SKILL.md rules for every input
- What to change: the existing cases covered about 25 inputs of `reschedule.sh`. Added a table driven check to `scripts/test-reschedule.sh`: 1600 inputs (4 interval lists, stages 0 to 7, 5 qualities, assisted or not, importance 1 to 5), each compared with a separate model of the "Schedule recall" rules written in awk. No script changed. Found in a fresh audit by asking which rule table had no full test.
- Who benefits: a person whose due dates come from this script, and the study owner, since a drift between SKILL.md and the script would change when questions return.
- How to verify: `sh scripts/test-reschedule.sh` prints `reschedule matrix: 1600 cases matched the SKILL.md rules`. Two changes to the script (importance cap from 4 to 5, day cap test changed to 60) each made the suite fail. No mismatch was found on the current script.
- Size: small. Status: done (dev, see CHANGELOG). The suite now takes about 30 s. Evals not run in this environment.

### 91. Eval harness must notice a write to the real state folder
- What to change: `eval/run.sh` tells the model to use a sandbox state folder but runs it with the real `HOME` and Bash access. AGENTS.md rule 7 says to check the real `~/.save-point` before and after, and nothing did. Now the script fingerprints the real folder (names, owners, sizes, times, checksums) before the first scenario and after the last, and exits 3 with a message if it differs. Found in a fresh audit by reading the harness against AGENTS.md.
- Who benefits: a contributor who runs evals on a machine where they keep real Save Point records. A model that ignored the sandbox path would have changed those records with no sign.
- How to verify: `sh scripts/test-eval-run-args.sh` runs 19 checks with a stub `claude`. 5 fail on the old script: a write, a new folder, a removed folder, and a created folder when none existed.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment (no `claude` tool). A person using Save Point in another window during a run would cause a false alarm. The message says to check the folder.

### 94. Maintenance guide must say how to cut a release
- What to change: `docs/maintenance.md` explained the version bump but not the rest of a release: promote, changelog heading, tag, release notes, pin check. Added a 10 step "Cutting a release (owner only)" list. It also records a gap: version 0.12.0, latest tag v0.9.0, and no changelog heading for 0.10.0 to 0.12.0. Found in a fresh audit by reading the docs as a maintainer who must ship a release.
- Who benefits: the owner at release time, and a company that asks how versions are produced.
- How to verify: `sh scripts/check-versions.sh` and `sh scripts/check-links.sh` pass. The pin check in step 9 was run in a temp HOME with `--ref v0.9.0` and wrote a `VERSION` file. Not run: the tag, release and merge-back steps, since they belong to the owner.
- Size: small. Status: done (dev, see CHANGELOG). Docs only.

### 96. Eval scenarios for `settings`, `start --diff`, and unavailable persistence
- What to change: the 19 scenarios in `eval/scenarios/` cover close, guess, assisted, no-leak, drift, dispute, teach, cross-repo, document, persona, intervals, interruptions, flow, repetition and snooze. They do not cover three documented behaviors in `save-point/SKILL.md`: `/save-point settings` must never show repository answers, `/save-point start --diff` must quiz only on changed files, and an unwritable `~/.save-point` must give a stated in-session fallback with no claim that recall was saved. Add one scenario and one assert for each. Do not change any existing assert. Found in the eleventh audit pass by listing SKILL.md commands against the scenarios.
- Who benefits: a company reviewer who is told the privacy and honesty rules are tested, and the research study, which depends on those rules holding.
- How to verify: each new scenario passes on the default model with the run count recorded in `eval/RESULTS.md`, and fails when the matching SKILL.md rule is removed on a scratch copy. Needs a model command line tool that can run in the environment, so a run without one can only write the scenario and mark it not run.
- Size: medium. Status: partly done (dev, see CHANGELOG). The three scenarios `s20-settings-no-leak`, `s21-start-diff` and `s22-persistence-unavailable` and their asserts are written. One recorded run of the three gave 1 of 3: s22 passed, s20 failed once on a saved answer marker in the second settings reply, s21 failed once because the question reply did not name the changed function. Separate runs of each also passed once (s20 twice, s21 once, s22 once). On 2026-12-01 s20 and s21 were run together three times with `EVAL_KEEP_WORK=1` on the default model: 6 of 6 passed, so neither earlier failure reproduced and no sandbox was kept. s22 was not rerun. Removal checks were run on 2026-12-01 on a scratch copy of the repo, one run each: s20 failed without the `never shows repository answers` rule (leak in reply 06), s22 failed without the `Handle unavailable persistence` section (the reply said it was saved), and s21 PASSED without the `--diff` rules, because its user turn asked for the committed change. The s21 turn was changed to say only `Test me`. Now s21 passes with the rules (2 of 2) and fails without them (0 of 1). On 2026-12-03 s20 and s22 ran together, then s21 and s22 together, default model, `EVAL_KEEP_WORK=1`: 4 of 4 passed (s20 once, s21 once, s22 twice), and the real state folder was unchanged. No log was saved with `record-results.sh`, so `eval/RESULTS.md` is not updated. On 2026-12-03 s20 to s22 ran once more with `record-results.sh`: 2 of 3 (see item 113). On 2026-12-10 s22 was run three more times, one run each, default model: 3 of 3 passed, and the real state folder did not exist before or after. Left to do: keep a failed sandbox to see whether the earlier s20 failure was a real leak or an over broad marker. Counts are small, so treat them as a first check, not a pass rate.
- Update 2026-12-27: s21 was run three times alone on the default model with `EVAL_KEEP_WORK=1`, in the scheduled cloud environment: 0 of 3 passed. In all three kept sandboxes the reply stopped before any question. The model said a repo guard rule from the user's own `CLAUDE.md` and a hook blocked work on the fixture repo, whose remote is `octo/api`. So these failures came from the host settings, not from the skill or the scenario. This is the cause named in Needs the owner 16. It may also explain the earlier s21 blocker report of 2026-12-01, but that sandbox was not kept, so this is a guess. Do not count these 3 runs in a pass rate. Left to do: the owner decision in Needs the owner 16. Until then, an eval run on a machine with a personal guard rule is not a valid measure. The real state folder did not exist before or after. `eval/RESULTS.md` is not updated.
- Update 2026-12-01 (later run): s20 to s22 were run together twice on the default model. Run 1 gave 3 of 3 (s22 passed, first time rerun). Run 2 gave 2 of 3: s21 failed. In that run the first reply said it hit "a deliberate blocker" and asked no question, so no `recall.md` was written. Both runs are in `eval/RESULTS.md`. Across all recorded runs s21 has failed 2 of 6 and s20 and s22 have not failed since the first run. Left to do: find out why turn 1 of s21 reported a blocker (the sandbox was not kept in run 2), then decide if the scenario or the skill needs a change.
- Update 2026-12-02: s21 was run alone four times on the default model with `EVAL_KEEP_WORK=1`: 4 of 4 passed (16 of 16 asserts, 0 failures). The blocker reply from the earlier run did not reproduce, and no failed sandbox exists to inspect. Across all recorded runs s21 has now failed 2 of 10. Left to do: nothing that can be done without a failing sandbox. If s21 fails again, keep the sandbox and read turn 1. Logs are not added to `eval/RESULTS.md` (they were separate one scenario runs). Counts are small.

### 97. record-results.sh overwrites the raw log of an earlier run
- What to change: `eval/record-results.sh` names the saved log `results/<date>-<model>-<commit>.log`. Two runs on the same day, model and commit share one name, so the second copy replaces the first while the table still has two rows pointing at it. Found on 2026-12-01 when s20 to s22 were recorded twice. Make the script refuse to overwrite (or add a numeric suffix) so each row keeps its own log. Names of existing logs must not change.
- Who benefits: a reviewer who checks a row against its raw output, and the study, which counts runs. Today the second run silently destroys the evidence for the first.
- How to verify: a case in `scripts/test-record-results.sh` records two logs with the same date, model and commit: two files exist, each row points at its own file, and the contents differ as written. It fails on the current script.
- Size: small. Status: done (dev, see CHANGELOG). A second log with the same date, model and commit now gets `-2`, `-3` and so on. Two new cases in `scripts/test-record-results.sh` (6 checks) fail on the old script (3 of 14 failed) and pass now (14 of 14). The two earlier logs `...-run1.log` and `...-run2.log` keep their names.

### 98. Say how a repository with no remote is identified
- What to change: a repository with no remote is keyed by the absolute path of its checkout, so a git worktree or a second clone gets a different ID and no history. No user doc said so. Found in the run 98 audit by making a worktree of a local-only repository. Added a section to `docs/state-formats.md` and a test that pins the behavior. No script changed. Making worktrees share an ID would change how records are keyed, so it is Needs the owner 15.
- Who benefits: a person who keeps a local-only repository and uses worktrees, who would otherwise see their questions and history seem to vanish, and a company reviewer asking how identity works.
- How to verify: `sh scripts/test-repo-id.sh` prints `worktree ids ok`. It fails if the doc loses the worktree text or the behavior changes.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment.

### 100. Answer digest script must refuse an answer with a NUL byte
- What to change: `hash-answer.sh` held the answer in a shell variable, and the shell drops NUL bytes. `printf 'a\0b'` gave the digest of `ab`, with exit 0. The digest then did not match the bytes given, so a later tamper check on a stored `answer_sha256` could not be trusted for that input. It now exits 1 with one plain line and no digest. Digests of text answers are unchanged. Found in the 2026-12-02 audit by piping odd bytes into each script.
- Who benefits: a person whose recorded answer is checked later, and the study, which relies on the digest matching the recorded answer.
- How to verify: `sh scripts/test-hash-answer.sh` has 2 new checks (stdin and file). The stdin check fails on the old script. 27 of 27 pass now.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment. Not run on macOS (`tr` and `wc` are plain POSIX).

### 102. Link check must also check #anchors
- What to change: `scripts/check-links.sh` skipped the `#anchor` part of every link. The docs have four anchored links (`README.md#install`, `README.md#unsolicited-recall-is-on-by-default-claude-code`, `#alpha-status`, `docs/quickstart.md#requirements-and-platforms`). Renaming one of those headings left a dead link and a green CI. Now each anchor must match a heading in the target Markdown file, with GitHub's slug rule and `-1`, `-2` for repeated headings. Found in the fourteenth audit by renaming a heading and running the check.
- Who benefits: a new person who follows a link from the quickstart to the README and lands at the top of the page, and the maintainer who renames a heading.
- How to verify: `sh scripts/test-check-links.sh` has new cases for a missing anchor, a missing same-file anchor, a repeated heading and a heading inside a code fence. The first failed on the old script. Renaming `## Install` in the README made `sh scripts/check-links.sh` print `BROKEN ANCHOR`.
- Size: small. Status: done (dev, see CHANGELOG). Limits: headings with non-ASCII letters and HTML `<a name>` anchors are not handled, and anchors into non-Markdown files are skipped. Evals not run in this environment.

### 103. MCP server must fail at start when SKILL.md is a symbolic link
- What to change: `src/index.ts` checked `SKILL.md` with `access()`, which follows links. The catalog skips symbolic links on purpose, so the server started, then failed every client request with `Save Point skill is missing SKILL.md` on stderr only. The start check now uses `lstat` and needs a regular file, and the message says so. The catalog still skips links. A skill folder that is itself a link still works. Found in the fifteenth audit by pointing `SAVE_POINT_SKILL_DIR` at a folder holding a linked `SKILL.md`.
- Who benefits: an admin who builds the skill folder with links (stow, chezmoi, `ln -s`) and would otherwise see an unexplained failure in every host.
- How to verify: `cd mcp-server && npm test` runs 16 tests. The link test fails on the old `index.ts` and passes now.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment.

### 104. Installer must refuse a flag as the --ref value
- What to change: `install.sh --ref --dry-run claude` (the tag left out) took `--dry-run` as the ref and started a network clone, then failed with a git error. A git ref never starts with a dash, so a value that does is now refused at once with `--ref needs a tag or branch name, not '<value>'` and exit 1, before any clone or write. Real refs behave as before. Found in the sixteenth audit by running the installer with a flag after `--ref`.
- Who benefits: an IT reviewer or team lead who types a pin command and forgets the tag, and would otherwise get a network call and a git message instead of a plain error.
- How to verify: `sh scripts/test-install.sh` runs 181 checks. 10 of the 16 new checks fail on the old installer (the message and no-clone checks; the exit code and HOME checks already passed).
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment.

### 110. Quickstart and team guide must say how to remove a plugin install
- What to change: `docs/quickstart.md` ("Remove it") and `docs/teams.md` ("Removing it") only named `./install.sh --uninstall`. That command works on the skill folders and `settings.json`. It does not see a Claude Code plugin install, which the README removes with `/plugin uninstall save-point`. Both pages now say so. CI fails if the quickstart, the team guide or the README loses that command. Found in a fresh audit by reading the docs as an admin who rolled out by plugin.
- Who benefits: a team lead or IT admin who rolled out by plugin, and a new person who followed the quickstart. They would run the uninstall, see it succeed, and still have the plugin and its hook.
- How to verify: the two CI steps `verify quickstart doc matches the tool` and `verify team guide matches the tool` pass, and the team step prints `FAIL teams.md lacks plugin removal` on a copy without the sentence. `sh scripts/check-links.sh` passes.
- Size: small. Status: done (dev, see CHANGELOG). Docs and CI only. Not tried: an actual plugin install, since that needs Claude Code. Evals not run in this environment.

### 112. Repository id script must accept a path that starts with a dash
- What to change: `derive-repo-id.sh --doc -note.md` printed `dirname: invalid option -- 'd'` and `basename: invalid option` and gave no id. A folder named `-dir` failed the same way, with `cd`. The script now passes `--` to `cd`, `dirname` and `basename`. Output for ordinary paths is unchanged. Found in a fresh audit by giving each script a file whose name starts with a dash.
- Who benefits: a person with a document workspace whose file or folder name starts with a dash. The id keys every record, so they had no way to use Save Point on it.
- How to verify: `bash scripts/test-repo-id.sh` prints `dash paths: 3 cases passed`. On the old script the first new case fails with `FAIL dash file canonical`.
- Size: small. Status: done (dev, see CHANGELOG).

### 113. Record the s20 to s22 run and warn that user settings can derail an eval
- What to change: ran s20, s21 and s22 once on the default model on 2026-12-03 with `EVAL_KEEP_WORK=1` and recorded it in `eval/RESULTS.md` (2 of 3, raw log in `eval/results/`). s21 failed. The kept sandbox showed why: the model refused to read the sandbox repository because a global instruction on this machine allows only certain GitHub accounts, and the sandbox origin is `octo/api`. It said so in every reply and wrote no repository records. That is a harness condition, not a break of the contract. `eval/README.md` now says that eval sessions read the user's own settings and how to spot this failure. No script or assert changed.
- Who benefits: a reviewer who reads `RESULTS.md` and sees a failed row, and a maintainer who would otherwise chase a SKILL.md bug that is not there.
- How to verify: `sh scripts/check-eval-claims.sh` passes. The new row matches the raw log (`record-results.sh` cross-checks the counts).
- Size: small. Status: done (dev, see CHANGELOG). The row stays 2 of 3. It is not edited to hide the failure. Whether the harness should ignore user settings is Needs the owner 16.

### 116. hash-source.sh must accept `--`
- What to change: `hash-source.sh -- -f.md` printed `error: not a file: --` and gave no digest. Every other script that takes a path (`derive-repo-id.sh`, item 112) now accepts `--`. The script now drops one leading `--` (after `--snapshot <dir>` if given). Digests, output lines and snapshots are unchanged. Found in audit pass 24 and left as a note, fixed here.
- Who benefits: a person with a document workspace or a script that passes a file name it does not control, such as one that starts with a dash.
- How to verify: `sh scripts/test-hash-source.sh` prints `hash-source: 13 check groups passed`. On the old script the new group fails with `FAIL -- digest line`.
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment.

### 117. hash-answer.sh must not leave the answer in a temp file after a signal
- What to change: with an answer on stdin, `hash-answer.sh` copies it to a temp file in `$TMPDIR` and removed it only on a normal exit. A terminate signal left the answer text behind (mode 0600). The script now also cleans up on HUP, INT and TERM. `docs/security-and-privacy.md` said the script writes nothing to disk. It now says what it does write. Found in a fresh audit by reading the security page against the scripts, then sending SIGTERM mid-run.
- Who benefits: a security reviewer at a company, and a person whose answers hold details about their code. The record is meant to live only under `~/.save-point`.
- How to verify: `sh scripts/test-hash-answer.sh` prints `29 checks passed`. The new signal check fails on the old script (`FAIL temp file left after SIGTERM`). Digests are unchanged.
- Size: small. Status: done (dev, see CHANGELOG). Not fixed: `kill -9` or power loss still leaves the file, and the page says so. Evals not run in this environment. Not run on macOS.

### 120. Update a dev dependency with a critical advisory
- What to change: `npm audit` reported 1 critical finding in `cross-spawn` 7.0.6 (two advisories, both Windows only: command injection with batch files, argument injection with backslashes). It comes in through `@modelcontextprotocol/client`, a dev dependency used only by the tests. `npm audit --omit=dev` was already clean. `package-lock.json` now holds `cross-spawn` 7.1.2. No `package.json` change. Found in a fresh audit by running `npm audit` after `npm ci`.
- Who benefits: a security reviewer at a company who runs `npm audit` on the repository and sees a critical line, even though the shipped server does not load the package.
- How to verify: `cd mcp-server && npm audit` prints `found 0 vulnerabilities`, `npm run check` passes and `npm test` passes 16 of 16.
- Size: small. Status: done (dev, see CHANGELOG). Node 20 is covered by the `mcp-node20` CI job. Whether CI should run `npm audit` stays Needs the owner 10.

### 121. eval/elapse-days.sh with no arguments must print a usage line
- What to change: `eval/elapse-days.sh` with no arguments printed `elapse-days.sh: 12: 1: parameter not set` and exited 2. A bad day count already gave a usage line and exit 1. Check the argument count first so both give the same line and exit 1. Behavior with arguments does not change. Found in a fresh audit by running each helper with no arguments.
- Who benefits: a maintainer who writes or debugs an eval scenario with a `!!!` elapse line, who read the shell error as a crash.
- How to verify: `bash scripts/test-eval-run-args.sh` runs 5 new checks (24 total). Two fail on the old script (exit 2, no `usage:` line).
- Size: small. Status: done (dev, see CHANGELOG). Evals not run in this environment. A missing file named after the day count is still skipped silently, as before.

### 127. CI jobs must have a timeout
- What to change: both CI jobs had no `timeout-minutes`, so a hung step would hold a runner for the GitHub default of 6 hours. Set 15 minutes on `mcp-node20` and 20 on `test`. `scripts/check-workflow-permissions.sh` now also fails with `NO TIMEOUT` for a job without one. Found in a fresh audit by reading `ci.yml`.
- Who benefits: the owner and any contributor, who would wait on a stuck check and could use up Actions minutes.
- How to verify: `bash scripts/test-check-workflow-permissions.sh` runs 9 checks. The two new ones fail on the old script. This repository passes.
- Size: small. Status: done (dev, see CHANGELOG). The limits are guesses from run times, so raise them if a slow runner trips one.

### 129. State and cap the context cost of SKILL.md
- What to change: the agent reads all of `SKILL.md` (39918 bytes, about 10,000 tokens by a four bytes per token estimate) into context each time the skill runs. No document said so and nothing stopped it growing. `docs/teams.md` now says it, and `scripts/check-skill-size.sh` fails CI above 45000 bytes. Found in a fresh audit by measuring the files a session loads. No skill file changed.
- Who benefits: an engineer or manager at a company who asks what the skill costs per session before approving it, and a maintainer who would otherwise grow the file with no limit.
- How to verify: `sh scripts/test-check-skill-size.sh` runs 7 checks. A file one byte over the ceiling fails, and a test checks that `docs/teams.md` names the same ceiling and a size within 10 percent of the file.
- Size: small. Status: done (dev, see CHANGELOG). The token figure is an estimate and no model tokenizer was run. A smaller `SKILL.md` would cut cost but touches the behavior contract, so it is not proposed here.

### 130. Plugin manifest names license, repository and homepage
- What to change: `.claude-plugin/plugin.json` had no `license`, `repository` or `homepage`, though the LICENSE file and `package.json` say MIT. Added all three. `scripts/check-plugin.sh` now fails if one is missing or if license or repository differs from `mcp-server/package.json`. Found in a fresh audit by reading the manifest as a reviewer would.
- Who benefits: a security or legal reviewer at a company who runs a license scanner over installed plugins, and anyone who opens the plugin listing and wants the source link.
- How to verify: `sh scripts/test-check-plugin.sh` runs 16 checks. Five are new and fail on the old script.
- Size: small. Status: done (dev, see CHANGELOG). Not tried: a real `/plugin install` (no Claude Code plugin host here), so it is not confirmed that the host accepts these fields.
### 131. DEV-DIGEST.md length limit must be checked
- What to change: AGENTS.md says the digest stays under 60 lines. It was exactly 60 and nothing checked it. `scripts/check-digest.sh` now fails above 59 lines, and CI runs it with `scripts/test-check-digest.sh`. The digest was trimmed to 58 lines. Found in a fresh audit by counting lines against AGENTS.md.
- Who benefits: the owner, who reads the digest in two minutes and would otherwise watch it grow past that again, as it did before item 81.
- How to verify: `sh scripts/test-check-digest.sh` runs 5 checks. 59 lines pass, 60 fail, and the real file passes. Before the trim the repository check failed with 60 lines.
- Size: small. Status: done (dev, see CHANGELOG).

### 144. Source hash script gives a plain error when the snapshot path is a file
- What to change: `hash-source.sh --snapshot <path>` where `<path>` is an existing file printed `mkdir: cannot create directory ...: File exists`. It now prints `error: snapshot path is not a folder: <path>` and exits 1, and a failed `mkdir` gets `error: cannot create snapshot folder`. Nothing is written. Digests and snapshots for a good folder are unchanged. Found in the run 45 audit by passing a file as the snapshot path.
- Who benefits: an agent or person who mistypes the snapshot path in a document workspace. The agent reads that line when recording an answer.
- How to verify: `sh scripts/test-hash-source.sh` prints `13 check groups passed`. On the old script the new group fails with the `mkdir:` message.
- Size: small. Status: done (dev, see CHANGELOG).

### 145. Answer digest script must accept a leading `--`
- What to change: `hash-answer.sh -- file` printed the usage line and exited 1, while `hash-source.sh` and `derive-repo-id.sh` accept one leading `--`. The script now drops one leading `--`. `hash-answer.sh --` alone reads stdin. Two files after `--` are still refused. Digests are unchanged. Found in the run 46 audit by passing `--` to each script.
- Who benefits: an agent that follows the shell habit of `--` before a path, and would otherwise see a usage error when recording an answer.
- How to verify: `sh scripts/test-hash-answer.sh` prints `30 checks passed`. On the old script the new group fails with `FAIL -- with file`.
- Size: small. Status: done (dev, see CHANGELOG).

### 147. README must name the scenarios that failed in a recorded run
- What to change: the README eval paragraph reported the s01 to s15 and s16 to s19 results but left out s20 to s22, whose four recorded runs gave 1 of 3, 3 of 3, 2 of 3 and 2 of 3 (s21 failed three times, s20 once). It now says so. `scripts/check-eval-claims.sh` fails when a scenario named in a `RESULTS.md` row with passes below total is not named in the README. Found in a fresh audit by reading the README as a skeptical engineer, then the results table.
- Who benefits: an engineer at a company who reads the README for evidence that the contract holds. A README that shows only passing runs overstates it.
- How to verify: `sh scripts/test-check-eval-claims.sh` runs 9 checks. Three are new. Against the old README the repository check printed three FAIL lines (s20, s21, s22).
- Size: small. Status: done (dev, see CHANGELOG). Not run: evals. The check compares ids only and cannot judge wording.

### 155. Test that symbolic links inside the skill folder are not served
- What to change: add a test in `mcp-server/test/errors.test.ts`. A link to a file and a link to a folder, both pointing outside the skill folder, must not be listed or read. The catalog already skips them because `listFiles` keeps only real files, but no test covered it (found in the fifty-second audit). No source changed.
- Who benefits: a security reviewer who needs proof that the server cannot be made to serve files outside the skill folder.
- How to verify: `cd mcp-server && npm test` runs 17 tests. With `isSymbolicLink()` added to the file check in `skill-catalog.ts`, the new test fails (16 of 17).
- Size: small. Status: done (dev, see CHANGELOG). The test skips itself if the system refuses to create links.

### 160. Test scripts must run on macOS sed
- What to change: `scripts/test-check-plugin.sh` and `scripts/test-check-requirements.sh` used `sed -i` with no suffix and the GNU-only address `0,/re/`. BSD sed on macOS reads the next argument after `-i` as a suffix, so these tests break there. They now use a `sedi <expr> <file>` helper (sed to a temp file, then mv). `scripts/check-test-sed.sh` fails CI if a script under `scripts/` calls `sed -i` or `0,/re/`. Found in a fresh audit by grepping for GNU-only calls outside the shipped scripts (item 70 covered only those).
- Who benefits: a contributor on a Mac, who could not run these two test scripts before sending a change.
- How to verify: `sh scripts/test-check-test-sed.sh` runs 7 checks. `check-test-sed.sh` fails on the old two test files. Not run: on a Mac (none here), so macOS behavior is by reading, not observed.
- Size: small. Status: done (dev, see CHANGELOG). `ci.yml` still has one `sed -i` in a CI step, which runs on ubuntu only.

### 162. Plugin validator passes with one warning (owner call, no change)
- What was tried on 2026-12-08: `claude plugin validate .` on dev: passed with 1 warning, `ICON_MISSING` (no square PNG, 512 to 2048 px, under 2 MB). The hooks file and manifest parse and pass. `mcp-server` `npm ci`, `npm run check` and `npm test` (17 of 17); all 20 `scripts/test-*.sh` run with `sh` (20 of 20 exit 0) and every `scripts/check-*.sh` (exit 0). The real `~/.save-point` was not touched.
- What to change: nothing yet. The icon is a branding choice, so it is under Needs the owner 17.
- Not tried: macOS. Evals not run: no scenario relates to this note.
- Who benefits: the owner, if the plugin is listed in a directory. Verify: `claude plugin validate .` reports no warning once an icon exists.
- Size: small. Status: blocked on the owner (Needs the owner 17).

### 169. Recall hook must not clean names it never shows
- What to change: with many repositories due, `check-due.sh` ran the name cleaning pipeline (`tr`, `iconv`, `sed`) for every due repository, though the nudge shows only the first 5 names. It now cleans a name only while fewer than 5 are collected. The count and the nudge text are unchanged. Found in a fresh audit by timing the hook with 1500 due repositories (12.5 s per prompt). At 500 it went from 4.4 s to 2.2 s here. The rest of the cost is the date check each due repository still needs.
- Who benefits: a consultant or team member with many repositories due, who pays this delay on every prompt.
- How to verify: `sh scripts/test-reschedule.sh` runs a stub `iconv` that counts calls. 60 due repositories give 5 calls, and the nudge is the same. On the old script the check fails with `name cleaning ran 60 times`. Skipped when `iconv` is missing.
- Size: small. Status: done (dev, see CHANGELOG). Not done: the date check per due repository, which keeps the rule that a bad date is not counted.

### 175. Keep the roadmap to work that is still to do
- What to change: 64 of the 174 items were audit passes that found no defect, about 60 KB of a 170 KB file. They hid the real items from a new reader. They now live in `docs/audit-log.md`. Future no-defect passes go there.
- Who benefits: the owner and any engineer who opens the roadmap to see what is left.
- How to verify: `grep -c '^### .*Audit note' ROADMAP.md` gives 0, and `docs/audit-log.md` holds 64 headings. The link check passes.
- Size: small. Status: done.

### 216. Recall hook must read a space before the colon
- What to change: `check-due.sh` matched a setting only as `key:` at the start of the line, so `interruption_style : manual_only` or `daily_limit : 0` (valid YAML) read as missing and the hook still nudged. It now accepts spaces or a tab before the colon. A longer key such as `daily_limit_extra` still does not match. Found in a fresh audit by writing hand-edited profiles with a due repository as control.
- Who benefits: a person or team admin who hand-edits `profile.md` to turn prompts off and writes the colon with a space.
- How to verify: `sh scripts/test-reschedule.sh`. 5 new checks. The first fails on the old script (`not quiet: space before colon, manual_only`).
- Size: small. Status: done (dev, see CHANGELOG). The form `key:value` with no space after the colon is still not read; YAML does not read it as a pair either.

### 219. The Codex agent manifest must be checked in CI
- What to change: `save-point/agents/openai.yaml` is what Codex reads for the skill name and starter prompt. No check looked at it, so a bad edit (empty field, tab indent, a prompt that no longer names `$save-point`) would ship unnoticed. Added `scripts/check-agent-manifest.sh` and `scripts/test-check-agent-manifest.sh`, run in CI. Found in a fresh audit that listed every tracked config file and asked which ones CI parses.
- Who benefits: a Codex user, who would see a blank or wrong skill chip, and a maintainer editing the file.
- How to verify: `sh scripts/test-check-agent-manifest.sh` runs 9 checks. Each of 7 broken copies fails with a message, and the real file passes.
- Size: small. Status: done (dev, see CHANGELOG). The check reads text with `sed`, so it is not a full YAML parser. Not tested in a real Codex host.

### 229. Installer must edit a settings.json that starts with a byte-order mark
- What to change: `install.sh` read `settings.json` as plain UTF-8, so a file that began with a byte-order mark (Windows Notepad adds one) failed to parse. The skill was installed, the file was left alone, and the person was told to register the hook by hand. Install and uninstall now read the file with the mark dropped and write it back with the mark kept. Files without a mark are written as before. Found in a fresh audit by installing into a settings file with a mark.
- Who benefits: a person who edited `~/.claude/settings.json` in a Windows editor, and an admin rolling out to such machines. They would otherwise have no recall hook and a note to fix it by hand.
- How to verify: `sh scripts/test-install.sh` runs 189 checks. 3 new ones fail on the old installer (hook not registered, other keys lost, model key lost after uninstall).
- Size: small. Status: done (dev, see CHANGELOG). Not tested in Claude Code itself with a marked file.

### 230. Installer dry run must also work for an uninstall
- What to change: `./install.sh --uninstall --dry-run` was refused with `--dry-run does not apply to --uninstall`. An IT reviewer could preview an install but not a removal. It now lists the skill folders it would remove and the recall hook entry it would take out, and changes nothing. Option order does not matter. Found in a fresh audit by combining flags.
- Who benefits: an IT admin who wants to see what a removal touches on a managed machine before running it.
- How to verify: `sh scripts/test-install.sh` runs 201 checks. 9 new ones fail on the old installer: the exit code, the named paths and the message. Both option orders leave every file byte for byte as it was.
- Size: small. Status: done (dev, see CHANGELOG). Tried on Linux only. Dry run of the Codex and Goose removal paths share the same code but have no separate check.

### 234. Test the real MCP server process over stdio
- What to change: `mcp-server/test/startup.test.ts` only started the real process and checked that it exited. The tests that talk to the server use an in-memory link, so the stdio wiring in `src/index.ts` was never exercised. Added a test that starts the process, sends `initialize` and a `list_skills` call as JSON lines, and checks both replies and an empty stderr. Found in a fresh audit by driving the process by hand.
- Who benefits: an MCP-only user, and a maintainer who edits `index.ts` or upgrades the MCP SDK. A break in the stdio path would show as a server that starts and never answers.
- How to verify: `cd mcp-server && npm test` runs 18 tests, 18 pass. With `serveStdio` in `index.ts` replaced by a no-op, the new test fails (3 failures in that run, one of them the new test).
- Size: small. Status: done (dev, see CHANGELOG). Tried on Node 22 only here. Node 20 is checked by the `mcp-node20` CI job.

### 238. Say that the installer rewrites settings.json with 2 space indents
- What to change: found in a fresh audit. `install.sh` and `--uninstall` write `settings.json` with `json.dump(indent=2)`, so a compact or 4 space file changes in every line, even when the only change is one hook entry (or none, after uninstall). Content and key order are kept. The byte-identical claim in item 3 holds only for files already in that layout. `docs/security-and-privacy.md` now says so. A new check in `scripts/test-install.sh` proves a compact file keeps every key and value through install and uninstall. No installer code changed.
- Who benefits: a person who tracks `~/.claude/settings.json` in a dotfiles repository, and an IT reviewer who diffs the file before and after.
- How to verify: `sh scripts/test-install.sh` runs 202 checks, 202 pass. The doc line is the only claim added.
- Size: small. Status: done (dev, see CHANGELOG). Not done: preserving the original layout, which needs a text level edit and carries more risk than the doc note.

### 244. Recall hook must not block the prompt on an unreadable state file
- What to change: `check-due.sh` ran `awk` on a `recall.md` with mode 000 and, under `set -e`, exited 2 with `awk: cannot open ... (Permission denied)`. Exit 2 blocks the person's prompt in Claude Code. An unreadable file now counts as missing, and awk errors are ignored. Found in a fresh audit by running the hook as user 65534. The previous pass ran it as root and could not prove the case.
- Who benefits: anyone with a shared or copied `~/.save-point` where one file has the wrong owner or mode, who would find every prompt blocked.
- How to verify: `sh scripts/test-reschedule.sh` prints `unreadable state files: hook exits 0 quietly`. On the old script it fails with `FAIL unreadable recall.md: exit 2`. The case needs root and `setpriv`, and is skipped with a note otherwise.
- Size: small. Status: done (dev, see CHANGELOG). Not run on macOS. Evals not run in this environment.

### 245. Recall hook reads the first of two identical keys (open question, no change yet)
- What to change: with `interruption_style: natural_boundaries` and, further down the same frontmatter, `interruption_style: manual_only`, `check-due.sh` reads the first line and nudges. A person who appends the opt-out at the bottom, instead of editing the old line, keeps getting prompts. Found in a fresh audit on 2026-12-20 by running the hook on such a profile with a due repository (it printed a nudge, exit 0). YAML calls a repeated key invalid and parsers disagree on which wins. Decide: last wins, any opt-out wins, or leave it and document "first line wins" in `profile.md`. Not changed here, because it alters how a scheduling setting is read.
- Who benefits: a person or team admin who hand-edits `profile.md` to turn prompts off by adding a line.
- How to verify: cases in `scripts/test-reschedule.sh` with a repeated `interruption_style` and `daily_limit` that match the decision.
- Size: small. Status: blocked on the owner (Needs the owner 20).

### 246. Stats script must read state files that start with a byte-order mark
- What to change: `stats.sh` did not see the first heading of a `savepoint.md` or `recall.md` that began with a byte-order mark, so that entry was left out of the HUD totals (`closes: 0`, `items: 0` for a one entry file). The recall hook already drops the mark (item 45). Now `stats.sh` drops it from line 1. Files without a mark give the same output. Found in a fresh audit by running the script on a marked file.
- Who benefits: a person who edits `recall.md` or `savepoint.md` in Windows Notepad and reads the HUD lifetime numbers, which would be one entry short with no sign why.
- How to verify: `sh scripts/test-stats.sh` prints `stats: BOM case passed`. On the old script the new check fails with `FAIL BOM: missing 'closes: 2'`.
- Size: small. Status: done (dev, see CHANGELOG). Not run on macOS (the awk escape `\357` is read by gawk and mawk here). Evals not run in this environment.

### 247. Repository id must drop credentials that hold an unencoded @
- What to change: found in a fresh audit by running `derive-repo-id.sh` on odd remotes. `https://user:p@ss@github.com/Acme/Repo.git` gave `ss@github.com/acme/repo`. SKILL.md says to drop any credentials. The script stripped only up to the first `@`, so part of the password stayed in the canonical string (which is written to state files) and the id differed from the same repository cloned without credentials. Now the script strips userinfo up to the last `@` of the authority. Not changed: a password with an unencoded `/` (the URL is ambiguous).
- Who benefits: a person who cloned with a token in the URL, and anyone who shares `~/.save-point` or pastes state files in an issue.
- How to verify: `sh scripts/test-repo-id.sh` passes with three new credential cases. On the old script it fails with `FAIL credentials kept for https://user:p@ss@github.com/Octo/API.git: ss@github.com/octo/api`.
- Size: small. Status: done (dev, see CHANGELOG). Ids change only for remotes of that malformed shape, where they were wrong. Ordinary ids are unchanged. Evals not run in this environment.

### 255. Interval lists must refuse an empty entry
- What to change: `reschedule.sh --check-intervals '1,,2'`, `'1,2,'` and `',1,2'` were accepted and printed `1, 2`, so the empty entry was dropped without a word. SKILL.md says an illegal list is refused and never repaired by dropping an entry. The script now refuses a list with an empty entry, a leading comma or a trailing comma. Lists with spaces, commas or both, as before, give the same output. Found in a fresh audit by feeding odd lists to the script.
- Who benefits: a person who types or hand-edits `recall_intervals` with a stray comma, who would otherwise store a list they did not write.
- How to verify: `sh scripts/test-reschedule.sh`. 5 new bad lists. The first fails on the old script (`FAIL illegal list accepted: '1,,2'`).
- Size: small. Status: done (dev, see CHANGELOG). A hand-edited `recall_intervals` with a stray comma now counts as the default, as SKILL.md says for any illegal list. Default intervals are unchanged. Evals not run in this environment.

## Needs the owner

1. Releases. Version is 0.12.0 but the latest tag is v0.9.0. Decide whether to tag a release from main, and who owns the changelog on release.
2. A format marker (for example `format_version:`) in `recall.md` and `savepoint.md`. This touches record formats, so it affects comparability across study versions.
3. Whether the MCP server should be published to npm.
4. Whether the installer's curl line should point at a tag instead of `main`.
5. A security contact address for SECURITY.md. This run will not invent one. Item 2 will use GitHub private vulnerability reporting unless you say otherwise.
6. Whether a macOS CI runner is acceptable cost-wise.
7. Whether `hash-source.sh` should verify an existing snapshot against its name and replace it if damaged (item 27). It is a safe change in my view, but snapshots are study evidence, so you decide.
8. What a non-numeric `daily_limit` such as `off`, `none` or `-1` should mean (item 38): no unsolicited prompts, or the default of 3. Today it is the default. It only affects hand-edited files.
9. How the recall hook should behave when its nudge is not acted on (found in the run 40 audit). The hook writes nothing, and the skill updates `last_prompt_at` only when it delivers a question. If the agent holds back (tests failing, user mid-task), `last_prompt_at` does not move, so the nudge is added again on every later prompt until a question is delivered. That costs tokens and may annoy. Options: leave it (the hook stays write-free, as `docs/security-and-privacy.md` says), have the skill record a suppressed check in `scheduler.md` so the gap applies, or let the hook write one small stamp. The last two change delivery behavior and the hook's "writes nothing" statement, so this is yours to decide.
10. Whether CI should run `npm audit --omit=dev --audit-level=high` (found in the run 54 audit). It would catch new advisories early, but it needs the network and would turn CI red on pull requests that did not cause the finding. A scheduled weekly job is another option.
11. Whether `skipped` and `deferred` entries should count as closes in `stats.sh` and the HUD (item 61). Today they do, and SKILL.md says they are not closes. Changing it alters the HUD number and anything that compares counts across versions.
12. Whether to add `.github/dependabot.yml` (npm for `mcp-server`, and GitHub Actions) with `target-branch: dev`, and `.github/CODEOWNERS` that names you for `install.sh`, `hooks/`, `.claude-plugin/` and `save-point/scripts/`. Both are repository settings for you to own. Dependabot opens its own pull requests, so it changes how much noise the repository makes. Branch protection on `main` (a required review and required CI) is also a setting only you can turn on. Found in the run 64 audit.
13. Whether CI actions should be pinned to full commit SHAs instead of `@v4` tags (found in the run 65 audit). SHA pins stop a moved tag from changing what CI runs, but they need a lookup of each SHA and a way to update them, which is usually Dependabot (see item 12). The actions used are `actions/checkout` and `actions/setup-node`, both from GitHub.
14. What an unrecognized `minimum_gap` such as `1h30m`, `2d` or `90` should mean (item 84): the 90 minute default (today), no unsolicited prompts, or more accepted forms. It only affects hand-edited files.
15. Whether a git worktree of a repository with no remote should share the main checkout's ID (item 98). Today it does not, because the ID is the path. Sharing would use the git common directory. It changes how records are keyed, so it touches comparability across study versions. Only local-only repositories are affected.
16. Whether `eval/run.sh` should start its sessions without the user's own settings (for example `claude --setting-sources project` or `--bare`) so a personal `CLAUDE.md` or hook cannot derail a scenario (item 113). It would make runs repeatable across machines, but it changes the conditions every recorded row was measured under, so earlier rows would not be strictly comparable. Today the README only warns about it.
17. Whether to add a plugin icon (item 162). `claude plugin validate .` warns `ICON_MISSING`. A listing may take the icon only once, at first save or submission, so pick it before the plugin is listed. It must be a square PNG or JPEG, 512 to 2048 px, under 2 MB.
18. Whether answer digests should treat the same text in different Unicode forms (composed or decomposed accents) as equal (found in the run 96 audit). Today `hash-answer.sh` hashes bytes after CRLF and quote-marker cleanup, so "café" typed two ways gives two digests. Changing it alters `answer_sha256` values and so touches comparability across study versions. It only matters if the same answer is compared across tools that normalize differently.
19. How often this maintainer should run. Audit pass 183 on 2026-12-15 was the latest of many in a row that found no defect: no roadmap item is ready, all 21 test scripts, all 13 check scripts and all 18 MCP tests pass, and probes of the hook with odd state folders (spaces, a directory named recall.md, a dangling link, a plain file) behaved correctly. More hourly runs now mostly add audit log entries. Options: slow the schedule (daily or weekly), pause it until you promote `dev`, or leave it. Only you can change the schedule.
20. Which line should win when a profile setting appears twice (item 245): the first (today), the last, or the stricter opt-out. It only affects hand-edited files.
