#!/usr/bin/env python3
import contextlib
import json
import os
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def config() -> str:
    server = {"type": "stdio", "command": sys.executable, "args": [os.path.join(ROOT, "setup", "mcp_stdio.py")]}
    return json.dumps({"mcpServers": {"gritvector": server}})


def config_file(text: str) -> str:
    handle, path = tempfile.mkstemp(prefix="gritvector-claude-mcp-", suffix=".json", dir=tempfile.gettempdir())
    with os.fdopen(handle, "w", encoding="utf-8") as out:
        out.write(text)
    return path


def lookup():
    import importlib.util
    spec = importlib.util.spec_from_file_location("gritvector_agent_lookup", os.path.join(ROOT, "backend", "app", "services", "agent_lookup.py"))
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


def main(argv: list[str]) -> int:
    finder = lookup()
    found = finder.check(finder.find("claude", override_vars=("GRITVECTOR_CLAUDE_BIN",)))
    if found.state != "runs":
        print("[gritvector] " + finder.sentence(found, finder.install("claude")), file=sys.stderr)
        return 1
    if "--print-config" in argv:
        print(config())
        return 0
    env = finder.child_env(found.path, keep=frozenset(k for k in os.environ if k.startswith("CLAUDE")))
    try:
        servers = config_file(config())
    except OSError as exc:
        print(f"[gritvector] Could not write the MCP server list to a file: {exc.strerror or exc}", file=sys.stderr)
        return 1
    try:
        cmd = finder.start_argv([found.path, "--mcp-config", servers, "--allowedTools", "mcp__gritvector", *argv], env)
        return subprocess.call(cmd, env=env)
    except finder.CommandLineRefused as exc:
        print(f"[gritvector] {exc}", file=sys.stderr)
        return 1
    finally:
        with contextlib.suppress(OSError):
            os.remove(servers)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
