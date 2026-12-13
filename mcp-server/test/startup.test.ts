import assert from "node:assert/strict";
import { spawn, spawnSync } from "node:child_process";
import { mkdirSync, mkdtempSync, symlinkSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import test from "node:test";

const projectRoot = resolve(import.meta.dirname, "..");

function start(skillDir: string) {
  return spawnSync(process.execPath, ["--import", "tsx", resolve(projectRoot, "src/index.ts")], {
    cwd: projectRoot,
    env: { ...process.env, SAVE_POINT_SKILL_DIR: skillDir },
    input: "",
    encoding: "utf8",
    timeout: 20_000,
  });
}

test("a missing skill folder stops the server at start with a plain message", () => {
  const result = start(join(tmpdir(), "save-point-no-such-folder"));
  assert.equal(result.status, 1);
  assert.match(result.stderr, /no SKILL\.md in .*save-point-no-such-folder/);
  assert.match(result.stderr, /SAVE_POINT_SKILL_DIR/);
});

test("a folder without SKILL.md stops the server at start", () => {
  const result = start(mkdtempSync(join(tmpdir(), "save-point-empty-")));
  assert.equal(result.status, 1);
  assert.match(result.stderr, /no SKILL\.md in/);
});

test("a SKILL.md that is a symbolic link stops the server at start", () => {
  const dir = mkdtempSync(join(tmpdir(), "save-point-link-"));
  const link = join(dir, "skill");
  mkdirSync(link);
  symlinkSync(resolve(projectRoot, "../save-point/SKILL.md"), join(link, "SKILL.md"));
  const result = start(link);
  assert.equal(result.status, 1);
  assert.match(result.stderr, /no SKILL\.md in .*not a symbolic link/);
});

test("a skill folder that is itself a symbolic link still starts", () => {
  const dir = mkdtempSync(join(tmpdir(), "save-point-dirlink-"));
  const link = join(dir, "skill");
  symlinkSync(resolve(projectRoot, "../save-point"), link);
  const result = start(link);
  assert.equal(result.status, 0);
  assert.equal(result.stderr, "");
});

test("a good skill folder starts and exits cleanly when input closes", () => {
  const result = start(resolve(projectRoot, "../save-point"));
  assert.equal(result.status, 0);
  assert.equal(result.stderr, "");
});

test("the started process answers initialize and list_skills over stdio", async () => {
  const child = spawn(process.execPath, ["--import", "tsx", resolve(projectRoot, "src/index.ts")], {
    cwd: projectRoot,
    env: { ...process.env, SAVE_POINT_SKILL_DIR: resolve(projectRoot, "../save-point") },
    stdio: ["pipe", "pipe", "pipe"],
  });
  let out = "";
  let err = "";
  child.stdout.on("data", (d) => (out += d));
  child.stderr.on("data", (d) => (err += d));
  const lines = () => out.split("\n").filter(Boolean).map((l) => JSON.parse(l));
  const reply = async (id: number) => {
    for (let i = 0; i < 400; i++) {
      const found = lines().find((m) => m.id === id);
      if (found) return found;
      await new Promise((r) => setTimeout(r, 50));
    }
    throw new Error(`no reply to request ${id}. stderr: ${err}`);
  };
  const send = (m: object) => child.stdin.write(JSON.stringify(m) + "\n");
  try {
    send({ jsonrpc: "2.0", id: 1, method: "initialize", params: { protocolVersion: "2025-06-18", capabilities: {}, clientInfo: { name: "t", version: "1" } } });
    const init = await reply(1);
    assert.ok(init.result.capabilities.tools);
    send({ jsonrpc: "2.0", method: "notifications/initialized" });
    send({ jsonrpc: "2.0", id: 2, method: "tools/call", params: { name: "list_skills", arguments: {} } });
    const listed = await reply(2);
    assert.deepEqual(listed.result.structuredContent.skills.map((s: { name: string }) => s.name), ["save-point"]);
    assert.equal(err, "");
  } finally {
    child.stdin.end();
    child.kill();
  }
});
