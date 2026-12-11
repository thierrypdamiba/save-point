# Contributing

Save Point's behavior is a contract, and the contract is the interesting part, so the most valuable contributions touch it.

## The one rule

The scenarios in [`save-point/features/`](save-point/features) are the behavior contract. Changes must preserve every scenario tagged `@integrity`, `@privacy`, or `@non_interruption`. If your change and a tagged scenario conflict, change the proposal, not the tag. [`save-point/reference/maintenance.md`](save-point/reference/maintenance.md) maps which feature file governs what, and lists the places prose and scripts must stay in agreement.

## What's most useful

- **War stories.** You ran it and the model leaked an answer, mislabeled assisted work, graded drift as forgetting, interrupted you mid-debug? That's a contract violation, so open an issue with the transcript. These are gold: each one becomes an eval scenario.
  - **Issues here are public.** Before you paste a transcript or state file, remove file paths, repository names, client names and any answer you would not publish. Save Point's state files hold a map of each codebase's sensitive paths. For a security problem, do not open an issue. Follow [`SECURITY.md`](SECURITY.md).
- **Eval scenarios.** [`eval/README.md`](eval/README.md) documents the harness (scripted turns, mechanical asserts on state files, harness actions for simulating time and code drift). Nearly every `@integrity` scenario is convertible, and coverage of a new one is a great first PR.
- **Host reports.** Codex and Goose installs are wired but less battle-tested than Claude Code. A session report covering what worked and what didn't moves them forward.

## Which branch

Read [`AGENTS.md`](AGENTS.md) first. Branch from `dev` and open your pull request against `dev`. Do not open a pull request against `main`. Only the owner promotes `dev` to `main`. CI must pass before a merge.

## Checks

- MCP server: `cd mcp-server && npm ci && npm run check && npm test`
- Scripts: each of these runs with `sh scripts/<name>` and CI runs all of them. Keep them green, and keep script behavior in agreement with the prose in `SKILL.md`.
  - `test-check-agent-manifest.sh`
  - `test-check-contributing.sh`
  - `test-check-digest.sh`
  - `test-check-eval-claims.sh`
  - `test-check-links.sh`
  - `test-check-modes.sh`
  - `test-check-plugin.sh`
  - `test-check-requirements.sh`
  - `test-check-sed-escapes.sh`
  - `test-check-test-sed.sh`
  - `test-check-skill-size.sh`
  - `test-check-workflow-permissions.sh`
  - `test-hash-answer.sh`
  - `test-hash-source.sh`
  - `test-install.sh`
  - `test-persona.sh`
  - `test-record-results.sh`
  - `test-eval-run-args.sh`
  - `test-repo-id.sh`
  - `test-reschedule.sh`
  - `test-stats.sh`
- Behavioral evals: `cd eval && ./run.sh` replays real model sessions. It needs a `claude` login and spends tokens, so it's run before releases rather than in CI. Run the scenarios your change touches.

Small fixes need no ceremony, so open the PR.
