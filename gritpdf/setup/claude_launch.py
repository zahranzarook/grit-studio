import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NOTE = ("You are Claude Code connected to gritpdf, the PDF editor on this computer, through its MCP server. "
        "Start with get_context; open_pdf shows a file in the window; the pdf tool does the job; render_pages to look; "
        "list_commands and run_command reach anything in the window's menus.")


def lookup():
    import importlib.util

    spec = importlib.util.spec_from_file_location("gritpdf_agent_lookup", ROOT / "backend" / "app" / "services" / "agent_lookup.py")
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


def private(text: str, suffix: str, made: list) -> str:
    fd, path = tempfile.mkstemp(prefix="gritpdf-", suffix=suffix)
    made.append(path)
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.write(text)
    return path


def main(argv: list[str]) -> int:
    finder = lookup()
    found = finder.find("claude", override_vars=("GRITPDF_CLAUDE_BIN",))
    claude = found.path
    if not claude:
        print("[gritpdf] " + finder.sentence(found, finder.install("claude")), file=sys.stderr)
        return 1
    launcher = str(ROOT / ("gritpdf.bat" if os.name == "nt" else "gritpdf"))
    config = {"mcpServers": {"gritpdf": {"type": "stdio", "command": launcher, "args": ["mcp"]}}}
    made: list[str] = []
    try:
        mcp_file = private(json.dumps(config), ".json", made)
        cmd = [claude, "--mcp-config", mcp_file, "--allowedTools", "mcp__gritpdf", "--append-system-prompt", NOTE, *argv]
        if finder.windows():
            try:
                cmd = finder.start_argv(cmd)
            except finder.CommandLineRefused:
                cmd = finder.start_argv([claude, "--mcp-config", mcp_file, "--allowedTools", "mcp__gritpdf", "--append-system-prompt-file", private(NOTE, ".txt", made), *argv])
        return subprocess.call(cmd, cwd=os.environ.get("GRITPDF_CALLER_DIR") or os.getcwd())
    except finder.CommandLineRefused as e:
        print(f"[gritpdf] {e}", file=sys.stderr)
        return 1
    finally:
        for path in made:
            try:
                os.unlink(path)
            except OSError:
                pass


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
