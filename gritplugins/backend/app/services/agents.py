"""What an agent needs to make extensions here: the formext MCP server's launcher, and GritConnect, the family hub that reaches every
installed Grit app's own tools, when it is installed. Standard library only, so setup/agents.py can use it too."""

import os
import shutil
import sys
from pathlib import Path

from app.services import paths

HUB = "gritconnect"
HUB_READS = ("family_apps", "suggest_app", "app_tools", "app_resources", "read_app_resource", "app_prompts", "get_app_prompt", "extensions_list")
CANDIDATES = (
    ".local/bin/gritconnect",
    ".cargo/bin/gritconnect",
    "Applications/GritConnect.app/Contents/MacOS/gritconnect",
)
SYSTEM = (
    "/Applications/GritConnect.app/Contents/MacOS/gritconnect",
    "/usr/local/bin/gritconnect",
    "/opt/homebrew/bin/gritconnect",
    "/usr/bin/gritconnect",
)


def launcher_name(platform: str | None = None) -> str:
    return "formext.bat" if (platform or sys.platform).startswith("win") else "formext"


def formext_command() -> list[str]:
    if paths.frozen():
        return [sys.executable, "mcp"]
    return [str(paths.repo_root() / launcher_name()), "mcp"]


def gritconnect_command() -> list[str] | None:
    """GritConnect's launcher on this computer, or None when it is not installed: GRITCONNECT_BIN, then the path, the usual install
    folders, and a gritconnect checkout beside this one."""
    found = os.environ.get("GRITCONNECT_BIN") or shutil.which("gritconnect")
    if found and os.path.isfile(found):
        return [found, "mcp"]
    home = Path.home()
    sibling = paths.repo_root().parent / "gritconnect" / "gritconnect"
    for p in [home / c for c in CANDIDATES] + [Path(s) for s in SYSTEM] + [sibling]:
        if p.is_file() and os.access(p, os.X_OK):
            return [str(p), "mcp"]
    return None


def mcp_servers(url: str | None = None) -> dict:
    """The MCP servers an agent started by the Studio gets: formext (aimed at this engine when url is given) and GritConnect when it is installed."""
    cmd = formext_command()
    formext: dict = {"type": "stdio", "command": cmd[0], "args": cmd[1:]}
    if url:
        formext["env"] = {"FORMEXT_URL": url}
    servers = {"formext": formext}
    hub = gritconnect_command()
    if hub:
        servers[HUB] = {"type": "stdio", "command": hub[0], "args": hub[1:]}
    return servers
