# Tool change checklist

Run for every added, renamed, removed or changed tool.

**The server**

- [ ] The tool follows the design rules in `../SUB-SKILL.md`: a workflow verb, explicit handles returned, revision taken and returned for edits, failures returned as text.
- [ ] Its description names only tools that exist, and says which tool uses its result next.
- [ ] If the typical order of calls changed, the `instructions` given to `MCPServer` at the top of `mcp/gritcut_mcp.py` say so.

**Everything that names the tools**

- [ ] `README.md`, the MCP server section: the tool count and the list of names.
- [ ] `../../mcp-workflows/references/tools.md` in this pack: regenerate it with `python setup/mcp_tool_reference.py`, never by hand, so names, limits and defaults match exactly.
- [ ] The workflows in `../../mcp-workflows/SUB-SKILL.md`, if a tool they use changed.
- [ ] `agents/manifest.json`: written by `./gritcut agents sync` (run it after the tools change, with the mirror of this pack); the family spec reads the tool count from it, so nothing about the count is edited by hand on the site.

**Checks**

- [ ] `python -m pytest tests -q`, including `tests/test_mcp_tools_documented.py`.
- [ ] `ruff check backend/app mcp setup tests` and `ruff format --check backend/app mcp setup tests`.
- [ ] Called from a host with the engine running (`./gritcut`): the tool appears in the listing, and a real call returns the handles the next step needs.
