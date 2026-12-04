#!/bin/sh
# Checks the files that /plugin install reads, as a whole.
# - .claude-plugin/plugin.json, marketplace.json and hooks/hooks.json are valid JSON
# - every skills path in marketplace.json holds a SKILL.md
# - every ${CLAUDE_PLUGIN_ROOT}/... script named in hooks.json exists and is executable
# - the marketplace and plugin names match plugin.json
# - plugin.json names a license, repository and homepage, and the license and repository match
#   mcp-server/package.json (when present)
# Needs python3 (CI only). Usage: sh scripts/check-plugin.sh [repo-root]
set -eu
[ $# -le 1 ] || { echo "usage: check-plugin.sh [repo-root]" >&2; exit 1; }
root=${1:-$(cd "$(dirname "$0")/.." && pwd)}
exec python3 -I - "$root" <<'PY'
import json, os, re, sys
root = sys.argv[1]
bad = []
def load(rel):
    p = os.path.join(root, rel)
    try:
        with open(p, encoding="utf-8") as f:
            return json.load(f)
    except Exception as e:
        bad.append("%s: %s" % (rel, e)); return None
plugin = load(".claude-plugin/plugin.json")
market = load(".claude-plugin/marketplace.json")
hooks = load("hooks/hooks.json")
if plugin is not None and market is not None:
    names = [p.get("name") for p in market.get("plugins", []) if isinstance(p, dict)]
    if plugin.get("name") not in names:
        bad.append("marketplace.json has no plugin named %r (plugin.json name)" % plugin.get("name"))
    if market.get("name") != plugin.get("name"):
        bad.append("marketplace name %r differs from plugin name %r" % (market.get("name"), plugin.get("name")))
if plugin is not None:
    for k in ("license", "repository", "homepage"):
        if not isinstance(plugin.get(k), str) or not plugin.get(k):
            bad.append("plugin.json has no %s" % k)
    pkg_path = os.path.join(root, "mcp-server", "package.json")
    if os.path.isfile(pkg_path):
        try:
            with open(pkg_path, encoding="utf-8") as f:
                pkg = json.load(f)
        except Exception as e:
            pkg = {}; bad.append("mcp-server/package.json: %s" % e)
        if pkg.get("license") and plugin.get("license") and pkg["license"] != plugin["license"]:
            bad.append("plugin.json license %r differs from package.json %r" % (plugin["license"], pkg["license"]))
        repo = pkg.get("repository", {})
        url = repo.get("url", "") if isinstance(repo, dict) else repo
        url = re.sub(r"\.git$", "", url)
        if url and isinstance(plugin.get("repository"), str) and plugin["repository"] != url:
            bad.append("plugin.json repository %r differs from package.json %r" % (plugin["repository"], url))
if market is not None:
    for p in market.get("plugins", []):
        for s in p.get("skills", []):
            if not os.path.isfile(os.path.join(root, s, "SKILL.md")):
                bad.append("skills path %s has no SKILL.md" % s)
if hooks is not None:
    cmds = []
    for ev in hooks.get("hooks", {}).values():
        for g in ev:
            for h in g.get("hooks", []):
                cmds.append(h.get("command", ""))
    if not cmds:
        bad.append("hooks.json names no hook command")
    for c in cmds:
        m = re.search(r'\$\{CLAUDE_PLUGIN_ROOT\}/([^"\s]+)', c)
        if not m:
            bad.append("hook command has no ${CLAUDE_PLUGIN_ROOT} path: %s" % c); continue
        f = os.path.join(root, m.group(1))
        if not os.path.isfile(f):
            bad.append("hook script missing: %s" % m.group(1))
        elif not os.access(f, os.X_OK):
            bad.append("hook script not executable: %s" % m.group(1))
if bad:
    for b in bad: print("FAIL " + b)
    sys.exit(1)
print("plugin files ok")
PY
