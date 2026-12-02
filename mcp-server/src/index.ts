#!/usr/bin/env node
import { lstat } from "node:fs/promises";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

import { serveStdio } from "@modelcontextprotocol/server/stdio";

import { createCatalogServer } from "./server.js";

async function main(): Promise<void> {
  const here = dirname(fileURLToPath(import.meta.url));
  const skillRoot = process.env.SAVE_POINT_SKILL_DIR || resolve(here, "../../../save-point");
  // Fail at start, not on the first client request. A wrong path would otherwise
  // start fine and then answer every client with "Internal server error".
  // The catalog serves regular files only and skips symbolic links, so a SKILL.md that is a link
  // must fail here too. It passed a plain access() check and then failed every client request.
  const source = process.env.SAVE_POINT_SKILL_DIR ? "SAVE_POINT_SKILL_DIR" : "the default skill folder";
  let found = false;
  try {
    found = (await lstat(join(skillRoot, "SKILL.md"))).isFile();
  } catch {
    // Missing or unreadable: reported below.
  }
  if (!found) {
    throw new Error(`no SKILL.md in ${skillRoot} (from ${source}). It must be a regular file, not a symbolic link. Set SAVE_POINT_SKILL_DIR to the save-point skill folder, or run the server from a full checkout.`);
  }
  serveStdio(() => createCatalogServer(skillRoot), {
    legacy: "serve",
    onerror: (error) => console.error("Save Point MCP transport error:", error),
  });
}

main().catch((error: unknown) => {
  console.error("Save Point MCP server failed:", error);
  process.exitCode = 1;
});
