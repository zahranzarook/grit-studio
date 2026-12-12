# Agents

GritConnect's MCP server is `gritconnect mcp` (stdio), and from v0.5.0 also Streamable HTTP at `http://127.0.0.1:5625/mcp` while the window or `gritconnect serve` runs (see HTTP below). In this repository it is already wired:

| Client | In this repository |
| --- | --- |
| Claude Code | `.mcp.json` |
| Codex | `.codex/config.toml` |
| Cursor | `.cursor/mcp.json` |

All three run `./gritconnect mcp`, which builds the command line on first use. An installed GritConnect answers the same way: `<the GritConnect program> mcp`.

For every project, add it to your user account instead: in the GritConnect window, press Connect beside Claude Code, Codex, Cursor, Antigravity or Grok (the installed app registers itself), or from a checkout:

```bash
./gritconnect cli agents install                 # Claude Code, Codex, Cursor, Antigravity and Grok
./gritconnect cli agents install codex,cursor    # some of them: claude, codex, cursor, antigravity
./gritconnect cli agents status                  # connected, missing, not connected, taken by another server, or no client
./gritconnect cli agents remove
```

Claude Code is set up with `claude mcp add --scope user gritconnect` (only a user-scope entry counts as connected; a project's `.mcp.json`, like this repository's, is left alone); Codex gets `[mcp_servers.gritconnect]` in `~/.codex/config.toml` (or `$CODEX_HOME`); Cursor gets `mcpServers.gritconnect` in `~/.cursor/mcp.json`; Antigravity (Google's `agy` program) gets `mcpServers.gritconnect` in `~/.gemini/config/mcp_config.json`, edited the way Cursor's file is (an older `~/.gemini/antigravity-cli/mcp_config.json` is never read or changed; the status says when only that one exists); Grok (xAI's Grok Build, the `grok` program) gets `[mcp_servers.gritconnect]` in `~/.grok/config.toml`, edited the way Codex's file is (Grok also reads a project's `.mcp.json`, so this repository's serves it too). GritConnect finds the `claude` program on the PATH it was started with, in the known install folders, or on your shell's PATH, so the window finds it however it was opened; `GRITCONNECT_CLAUDE_BIN` names it when it is somewhere else. Each file is copied to `<name>.bak-<time>` before it changes, other servers are left as they are (in mcp.json only the `gritconnect` entry's text changes, every other byte stays), and a server named `gritconnect` that GritConnect did not write is reported `taken` and left alone. A config.toml that is not valid TOML, and an mcp.json that is not plain JSON (comments or trailing commas), are never changed; the status says why. The entry starts the `./gritconnect` launcher of this checkout and carries the GritConnect settings that are set in your shell (`GRITCONNECT_DEV_ROOTS`, `GRITSTUDIO_ROOT`, `GRITSTUDIO_BIN`, `GRITCONNECT_CATALOG`, `GRITSTUDIO_CATALOG_PUBKEY`).

An agent counts as connected only while the program its entry starts is still there. When that program has been moved or deleted, or sat on a disk that is no longer attached, the agent's card says Not found with the program's path, `agents status` reports `missing` with the path in `program`, and Connect (or `agents install`) writes this copy of GritConnect in its place; `agents remove` takes the entry out.

On macOS, GritConnect will not connect an agent while it runs from a disk image (a mounted `.dmg` under `/Volumes`), because the agent could no longer start it once the image is ejected: drag GritConnect to Applications, open it from there and press Connect again. Disconnect (and `agents remove`) still works from a disk image. Running from an external drive under `/Volumes` is fine. A volume counts as a disk image when macOS mounted it quarantined (as it does for a downloaded `.dmg`) or read-only with a Mac file system; a read-only FAT, exFAT or NTFS drive counts as an external drive.

## Tools

| Tool | Changes anything | Returns |
| --- | --- | --- |
| `family_apps` | no | every Grit app (`id`, `name`, `kind`, `summary`, `mcp`, `state`, `installed`, `reach`) and where the list came from; `mcp_only` keeps the apps with an MCP server |
| `suggest_app` | no | for a task in the person's words, up to five apps, best first, each with `installed`, `reach` and the next step (load its tools, install it with Grit Studio, install Grit Studio first, or why an agent cannot drive it yet) |
| `app_tools` | no | one app's own tools with their input schemas, its server name and version, and its instructions; starts its server the first time |
| `call_app` | what the app's tool changes | the app's own result for one of its tools, unchanged; the app itself may refuse a change (see below the table) |
| `app_resources` | no | the resources one app offers (each with a `uri`) and its resource templates; empty with a note when the app declares no resources |
| `read_app_resource` | no | one resource's contents by `uri`, as embedded resource content |
| `app_prompts` | no | the prompt templates one app offers, with their arguments |
| `get_app_prompt` | no | one prompt filled with its `arguments`: the app's description and messages |

`app_tools` also says which of the app's tools are turned off (`hidden`) and whether it offers resources and prompts (`offers`).

GritConnect has no consent step of its own for `call_app`: what it refuses is what the person turned off in its window. The app being called decides too. Every Grit app asks the person in its own window before an outside agent changes anything, and to the app GritConnect is an outside agent, so a changing call can come back refused, or wait for an answer, even though GritConnect let it through. The refusal is the app's own message and is passed on unchanged. The person opens the app and answers its question, or sets the app's Outside agents choice (Ask, Allowed or Blocked) in the app's own settings; only the app's window can change it, and under Blocked the app refuses every time.

## Apps per agent, and single tools

The window's Apps for picker chooses an agent (Claude Code, Codex, Cursor, Antigravity, Grok, or other agents); each card's On for switch offers that app to it or not. `./gritconnect cli for codex gritphoto off` does the same. An app turned off for an agent is left out of `family_apps`, `suggest_app` and the always-shown tools, and `app_tools`, `call_app` and the resource and prompt tools refuse it with the reason. The agent is known by `--client <name>` on `gritconnect mcp`, by `?client=<name>` on the HTTP address, or else by the name the agent sends when it starts (Claude Code sends `claude-code`, which counts as claude; a name that holds `antigravity` in any letter case counts as antigravity, though the name Antigravity sends has not been seen yet, so until it is an Antigravity session may still count as other agents); anything else counts as other agents.

The card's Tools panel turns single tools off for every agent (`./gritconnect cli tool gritphoto erase_all off`): left out of `app_tools` and the always-shown tools, refused by `call_app`. The panel lists the tools GritConnect saw when it last started the app; Load tools starts it once to see them. Settings are read again on every request, so running servers follow a change at once (an agent that cached its tool list sees always-shown tools change the next time it lists them).

## Profiles

A profile is a name for a set of apps off, tools off and start policies. Save one from an agent's current settings (Profiles, then Save, in the window; `./gritconnect cli profile save <name> --from <agent>`), choose it for any agent with the Profile picker (`profile use <agent> <name>`), and share it: `profile export <name>` writes `gritconnect-profile-<name>.json` to Downloads (never over an existing file), `profile import <file>` (or Import in the window) reads one. A profile in use adds to what is off for that agent and never turns anything back on; its start policies take the place of the app's own. Importing drops, and names, apps this GritConnect does not know and policies it does not have; another format, a name outside 1 to 40 letters, digits, spaces, hyphens and underscores, or a file over 256 KB is refused. An app a profile turns off is refused with the profile's name.

```json
{ "format": "gritconnect-profile", "format_version": 1, "name": "Quiet desk",
  "apps_off": ["gritphoto"], "hidden_tools": { "gritphoto": ["erase_all"] }, "start": { "gritstudio": "session" } }
```

## When an app's server starts

| Policy | Starts | Stops |
| --- | --- | --- |
| `demand` (default) | the first time an agent needs the app | after `GRITCONNECT_IDLE_MINUTES` (10) without a call, checked at the next request; or when the session ends |
| `session` | in the background when an agent's session starts, so the first call does not wait | when the session ends |
| `keep` | the first time an agent needs it | when the session ends (or, over HTTP, when the window or `serve` stops) |

Set it on the card's start select or with `./gritconnect cli start <id> demand|session|keep`. Over HTTP all sessions share the app servers, so `keep` holds an app across sessions.

## HTTP

Press Start in the window's HTTP bar, or run `./gritconnect cli serve` (`--port N`, else `GRITCONNECT_HTTP_PORT`, `http_port` in settings.json, or 5625). The server listens on 127.0.0.1 only and implements Streamable HTTP (protocol 2025-06-18; older versions accepted):

- every request carries `Authorization: Bearer <token>`; the token is 64 hex characters in `http-token` in GritConnect's folder (readable by you only), shown by `./gritconnect cli http token` and Copy setup, and replaced by `./gritconnect cli http rotate` or New token (the old one stops working at once)
- the `Host` must be this computer at this port and an `Origin`, when sent, a page on this computer (DNS rebinding cannot reach it)
- `initialize` returns an `Mcp-Session-Id`; later requests need it (400 without, 404 for an ended one); DELETE ends a session
- notifications get 202; GET gets 405, because GritConnect sends no server stream (so no list-changed notices over HTTP)
- calls are answered one at a time, as on stdio; app servers started over HTTP are shared by all HTTP sessions and stop with the window or `serve`

For Claude Code: `claude mcp add --scope user --transport http gritconnect http://127.0.0.1:5625/mcp --header "Authorization: Bearer <token>"` (Copy setup gives this line with the token). Refused requests are written to the activity log with the reason.

The list is short on purpose: one line per app and no app's tools. An app's tools enter the conversation only when `app_tools` is called for it, so GritConnect stays small however many apps are installed. The server's instructions tell the agent that GritConnect never installs and that Grit Studio installs and updates the Grit apps, and that GritConnect does not handle skills: the Grit apps' released skills are in gritskills.

## How an app's server is started

`reach` in `family_apps`, and `./gritconnect cli reach`, show the route for each app:

| Route | When | Started as |
| --- | --- | --- |
| `dev` | a checkout of the app (`<folder>/<app>` holding its launcher) is in a folder listed in `GRITCONNECT_DEV_ROOTS` | `<checkout>/<launcher> mcp` (the app's own bridge, which starts or attaches to its engine) |
| `gritstudio` | Grit Studio installed the app and its program is found | `<Grit Studio program> app-mcp <id>` (always the installed version) |

`./gritconnect` sets `GRITCONNECT_DEV_ROOTS` to the folder that holds the GritConnect checkout when it is not set, so Grit app checkouts beside it are found; set it empty to turn that off. Grit Studio's program is `GRITSTUDIO_BIN`, else `gritstudio-cli` or `gritstudio` on PATH, else `/Applications/Grit Studio.app` on macOS. Grit Studio starts an install only when the install's `form-app.json` names a launcher (`agents.mcp.command`); until the apps' bundles carry one, installed apps are reached through their checkouts.

An app's server inherits GritConnect's environment, so what an app needs (GritSpace's `FORMMD_MCP_TOKEN`) is set once in the client's config for gritconnect. `GRITCONNECT_START_TIMEOUT` (120 s) and `GRITCONNECT_CALL_TIMEOUT` (900 s) bound the waits. A started server lives as long as the client's GritConnect session and ends with it.

## Always showing one app's tools

For an app you use all the time, turn on "Always show tools" on its card in the window, or run `./gritconnect cli expose gritphoto on` (saved in GritConnect's `settings.json`; `GRITCONNECT_EXPOSE=gritphoto,gritstudio` does the same for one session) makes GritConnect start it when the client lists tools and show its tools directly, as `gritphoto__<tool>`, described with `[GritPhoto]` in front. The client then sees them without `app_tools`; GritConnect tells it when the app's tools change. Off for every app by default, because each exposed app costs its whole tool list in every conversation. `expose gritphoto off` takes it out.

## Secrets, the file check, hooks and tracing

Open Safety in the window, or use the command line:

```bash
./gritconnect cli secret set formmd FORMMD_MCP_TOKEN < token.txt   # read from stdin, kept in the system keychain
./gritconnect cli secret list                                      # names and whether each is in the keychain
./gritconnect cli secret remove formmd FORMMD_MCP_TOKEN
./gritconnect cli redact off                                       # results as apps send them (the log is still cleaned)
./gritconnect cli verify gritphoto                                   # check its installed files now
./gritconnect cli verify --trust gritphoto                           # accept the files as they are (only without Grit Studio 0.46.0's record)
./gritconnect cli hook before "python3 /path/policy.py"            # off: hook before off
./gritconnect cli hook after "python3 /path/audit.py"
./gritconnect cli telemetry http://127.0.0.1:4318                  # off: telemetry off
```

A secret is given to that app's server only, as the environment variable named, when GritConnect starts it; a running server keeps the value it started with. If the keychain cannot be read (on Linux, no Secret Service running), the app is not started and the agent is told why.

A before hook gets one JSON object on stdin: `event` ("before"), `call` (`call_app`, `read_app_resource` or `get_app_prompt`), `app`, then `tool` for a tool call, `uri` for a resource read or `prompt` for a prompt, `arguments` (the tool's or the prompt's arguments, or the `uri`; secrets hidden), `client`, `transport` and `gritconnect`. To refuse, print `{"decision":"deny","reason":"..."}` or exit with 2 (the first line of stderr is the reason); exit 0 with nothing printed, or `{"decision":"allow"}`, lets the call run. If the hook cannot start, exits otherwise, prints something that is not JSON or takes longer than 10 s (`GRITCONNECT_HOOK_TIMEOUT`), the call is refused. The after hook gets the same fields plus `ok`, `ms` and `result`; what it prints is ignored. Hooks apply to everything sent to an app: tool calls (`call_app` and always-shown tools), resource reads (`read_app_resource`) and prompts (`get_app_prompt`).

## Activity

Every GritConnect server appends one line per event to `log.jsonl` in GritConnect's settings folder: a session starting (the client's name, the agent it counts as, stdio or HTTP), HTTP starting, stopping and refusing a request, each tool call (GritConnect's tool, the app and the app's tool, whether it worked, how long it took, how many secrets were hidden) and each app server started (route, tool count, the file check, or why not), and each hook's decision. Arguments and results are never recorded, and every line is passed through the same hiding of secrets. The window's Activity panel shows it as it happens; the file rolls over at 1 MB.

## Where the list comes from

`family_apps` and `suggest_app` read the signed family catalogue once per session, on the first tool call, and fall back to the list built into GritConnect. The catalogue is formcompiler's public download store, `https://dl.grittech.io/catalog/apps.json` (or `GRITCONNECT_CATALOG`: an https or loopback address, or a file), with its `.sig`; when it cannot be fetched, Grit Studio's kept copy is used. It must be signed with a key GritConnect trusts: the keys in `core/catalog_keys.txt`, the same as Grit Studio's, plus `GRITSTUDIO_CATALOG_PUBKEY`. `GRITCONNECT_OFFLINE=1` reads only Grit Studio's copy; `GRITCONNECT_ALLOW_UNSIGNED=1` admits an unsigned one, for development. The answer's `source` names what was used and why, and `./gritconnect cli catalog` shows the same. Until the family's catalogue key pair exists, no key is trusted and the built-in list is used.

The `gritconnect-harness` skill (`.claude/skills/gritconnect-harness`) teaches the workflow.
