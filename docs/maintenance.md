# Maintenance

## Changing the version

The version is written in four files. Change all four in one commit:

- `.claude-plugin/plugin.json`
- `mcp-server/package.json`
- `mcp-server/package-lock.json` (the top `version` and the `packages[""]` entry; `npm install --package-lock-only` updates both)
- `mcp-server/src/server.ts` (the `version` in the server name block)

CI runs `sh scripts/check-versions.sh` and fails if they differ. Tags and releases belong to the owner.

## Cutting a release (owner only)

Tags and releases belong to the owner. Nobody else tags, and automated runs never do. This is the order to follow. Each command is run from the repository root.

1. Promote. Open a pull request from `dev` into `main` and merge it once CI is green.
2. Check out `main` and pull. Run `git status` and confirm it is clean.
3. Choose the version. Use a new patch number for fixes only, and a new minor number for new options or changed behavior. The file `CHANGELOG.md` under `Unreleased` shows which it is.
4. Change the version in the four files listed above, in one commit. Run `sh scripts/check-versions.sh`. It prints `version <number>` when all four agree.
5. In `CHANGELOG.md`, rename `Unreleased` to the new version and the date, for example `## 0.13.0 (2026-12-15)`. Add an empty `## Unreleased` heading above it.
6. Run the checks CI runs: `cd mcp-server && npm ci && npm run check && npm test`, then `sh scripts/test-install.sh` and `sh scripts/test-reschedule.sh`. The full list is in `.github/workflows/ci.yml`.
7. Commit, push `main`, and wait for CI to pass.
8. Tag the commit: `git tag v<number>` and `git push origin v<number>`. Then create the GitHub release from that tag and paste the changelog section as its notes.
9. Check the pin works. In a temporary home, run `HOME=$(mktemp -d) ./install.sh --ref v<number> claude`, then `cat` the `VERSION` file it wrote under `.claude/skills/save-point/`. It must show the new number. This clones from GitHub, so it needs the network.
10. Merge `main` back into `dev` so the version and changelog edits are on both branches.

A team that wants a fixed version installs with `./install.sh --ref v<number>`. The curl one-liner follows `main` until that line is pointed at a tag, which is an owner decision (`ROADMAP.md`, Needs the owner 4).

Known gap: the version is 0.12.0 and the latest tag is v0.9.0, and `CHANGELOG.md` has no heading for 0.10.0 to 0.12.0. The first release from this list will cover all of that under one heading.
