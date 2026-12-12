---
name: install-and-boot
description: Installs, boots and diagnoses a GritBricks checkout through the ./gritbricks dispatcher and setup scripts. Use for a fresh clone, install, doctor, boot, ports, environment variables, the data folder and the window key.
---

# Install and boot

## Prerequisites

`./gritbricks doctor` is the authority; its rules live in `setup/doctor` and `setup/lib.sh`. Today: Node 22.12 or newer with npm, Python 3.12 or newer, and for desktop builds Rust (`https://rustup.rs`) plus `libwebkit2gtk-4.1-dev` on Linux. When the README and the doctor disagree, follow the doctor.

## Install order

| Command | Effect |
| --- | --- |
| `chmod +x gritbricks gritbricks_oc_install build_app` | One time, on macOS and Linux, if the checkout lost the bits. |
| `./gritbricks install` | Same as `./gritbricks_oc_install`: the engine venv in `backend/venv` from `backend/requirements.txt`, then the window's packages with `npm ci`. Asks nothing; stops at the first error. |
| `./gritbricks install --lite` | Accepted for formcompiler's sake and installs the same: GritBricks has no optional heavy part. |
| `./gritbricks install-desktop` | Installs PyInstaller into the engine venv and checks the Rust and Tauri toolchain. |

Windows uses the `.bat` twins: `gritbricks_oc_install.bat`, `gritbricks.bat`, `build_app.bat`.

## Boot

| Command | Starts |
| --- | --- |
| `./gritbricks` (also `boot`, `dev`) | The engine on 127.0.0.1:8410 and the window's Vite server on localhost:5410; Ctrl-C stops both. |
| `./gritbricks backend` | The engine only. |
| `./gritbricks frontend` | The window only; it proxies `/api` to the engine's port. |
| `./gritbricks build` then `./gritbricks serve` | The window built into `frontend/dist`, served by the engine on 8410. |
| `./gritbricks desktop dev` | The Tauri shell with the frozen engine beside it (freezes once if there is none). |
| `./gritbricks mcp` | The MCP server on stdio (the gritbricks-driving pack). |
| `./gritbricks cli [subcommand] [args]` | One catalogue command (`cli run [id] name=value`) or a subcommand of its own (`cli --help` lists them) from the shell. |
| `./gritbricks claude`, `codex`, `cursor`, `antigravity` | That agent program in the current folder with the MCP server attached; `--print-config` first shows what it would do. |
| `./gritbricks agents sync`, `check`, `status`, `install` | The skills mirrors and manifest, the kit's checks, what each agent program has been given, and registering GritBricks for the person everywhere. |

`./gritbricks` and `./gritbricks backend` run the engine without reload, so an edit does not restart it, drop the open model or write a new window key. One person editing alone can ask for uvicorn's reload with `GRITBRICKS_RELOAD=1` or `./gritbricks backend --reload`; with several agents in one tree, leave it off, or start your engine through `backend/gritbricks_engine.py` (`sub-skills/verify/SUB-SKILL.md`, "Looking at the window").

After booting, `python3 skills/gritbricks-harness/scripts/health_probe.py --wait 30` waits for `GET /api/health`. A busy port stops the boot with a sentence. Move the engine with `GRITBRICKS_PORT` (the window's proxy follows it) instead of stopping a process you did not start; other agents may boot from the same tree.

## Data folder and the window key

The engine keeps its state in `GRITBRICKS_DATA_DIR`, else beside the app with `GRITBRICKS_PORTABLE=1`, else the platform's app data folder under `GritBricks`. For a throwaway run set `GRITBRICKS_DATA_DIR` to a temporary folder; never point a trial at the owner's real data folder.

Every route that changes something needs the window key, sent as a header; only `/api/health` is open. The window gets the key from the engine at start; an outside agent never needs it, because it comes in through MCP. A probe that gets 401 or 403 on a write route is the guard working, not a bug. `references/ports-and-env.md` lists every variable and file.

## Common failures

- `engine venv missing, run ./gritbricks install`: the scripts source `backend/venv`; run the install.
- The doctor says Node is too old: install Node 22.12 or newer; do not lower the floor in `setup/lib.sh`.
- The window loads but every action fails: the engine is not on the port the proxy uses (`GRITBRICKS_PORT`, `GRITBRICKS_BACKEND_PORT`).
- `desktop dev` or `desktop build` fails on Linux at WebKitGTK: install `libwebkit2gtk-4.1-dev`; the doctor names it.
