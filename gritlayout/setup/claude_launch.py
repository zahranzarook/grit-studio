#!/usr/bin/env python3
"""./gritlayout claude and gritlayout.bat claude: Claude Code in this terminal with GritLayout's MCP tools attached through the stdio bridge, which starts the engine when it is not running."""

import json
import os
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NOTE = ("You are Claude Code with GritLayout's tools (the gritlayout MCP server). Work on the document open in GritLayout: "
        "start with get_document or outline, find commands with find_commands, change things with run_commands, and look with preview or look. "
        "Use the gritlayout-harness skill when it is available.")


def config() -> str:
    server = {"type": "stdio", "command": sys.executable, "args": [os.path.join(ROOT, "setup", "mcp_stdio.py")]}
    return json.dumps({"mcpServers": {"gritlayout": server}})


def private_file(text: str, suffix: str) -> str:
    fd, path = tempfile.mkstemp(prefix="gritlayout-claude-", suffix=suffix)
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.write(text)
    os.chmod(path, 0o600)
    return path


def main(argv: list[str]) -> int:
    sys.path.insert(0, os.path.join(ROOT, "backend", "app", "services"))
    import agent_lookup
    found = agent_lookup.check(agent_lookup.find("claude", override_vars=("GRITLAYOUT_CLAUDE_BIN",)))
    if found.state != "runs":
        print("[gritlayout] " + agent_lookup.sentence(found, agent_lookup.install("claude")), file=sys.stderr)
        return 1
    if "--print-config" in argv:
        print(config())
        return 0
    settings, note = private_file(config(), ".json"), private_file(NOTE, ".txt")
    try:
        cmd = [found.path, "--mcp-config", settings, "--allowedTools", "mcp__gritlayout", "--append-system-prompt-file", note, *argv]
        try:
            cmd = agent_lookup.start_argv(cmd)
        except agent_lookup.CommandLineRefused as exc:
            print(f"[gritlayout] {exc}", file=sys.stderr)
            return 1
        return subprocess.call(cmd, cwd=os.environ.get("GRITLAYOUT_CWD") or ROOT, env=agent_lookup.child_env(found.path))
    finally:
        for path in (settings, note):
            try:
                os.unlink(path)
            except OSError:
                pass


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
