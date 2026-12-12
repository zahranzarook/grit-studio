# Getting started

## Requirements

Node 20.19 or newer (or 22.12), and Python 3.12 or newer. Desktop builds also need Rust (https://rustup.rs). `./gritanimate doctor` checks all of it.

## macOS and Linux

```shell
chmod +x gritanimate_oc_install gritanimate
./gritanimate_oc_install
./gritanimate
```

## Windows

```shell
gritanimate_oc_install.bat
gritanimate.bat
```

## Commands

| Command | What it does |
|---|---|
| `./gritanimate` | boots the engine and the interface together |
| `./gritanimate install` | installs the backend and the frontend |
| `./gritanimate backend` | the engine only |
| `./gritanimate frontend` | the interface only |
| `./gritanimate build` | production build into `frontend/dist` |
| `./gritanimate serve` | serves the built interface from the engine on 9494 |
| `./gritanimate freeze` | freezes the engine for the desktop app |
| `./gritanimate desktop dev` | the desktop app against the dev servers |
| `./gritanimate desktop build` | builds the installers, same as `./build_app` |
| `./gritanimate doctor` | checks the toolchain, installs and ports |
| `./gritanimate clean` | removes build output (`--all` adds the venv and node_modules) |

## Ports

| Service | URL |
|---|---|
| Interface | http://localhost:5194 (Vite, local only, proxies `/api`) |
| Engine | http://127.0.0.1:9494 (FastAPI, local only) |

## Configuration

Everything is set through environment variables in the shell; no `.env` file is read.

| Variable | What it does |
|---|---|
| `GRITANIMATE_DATA_DIR` | the folder for the library, settings, exports and logs |
| `GRITANIMATE_LIBRARY_DIR` | the movie library alone, when it should live elsewhere |
| `GRITANIMATE_FFMPEG` | the ffmpeg program to use for ProRes, HEVC and MP3 |
| `GRITANIMATE_PORT` | the engine's port (9494 from source; the desktop app picks its own) |
| `GRITANIMATE_PORTABLE` | `1` keeps the data beside the app |
| `GRITANIMATE_SAFE_GRAPHICS` | Linux desktop: `1` or `2` for graphics drivers that draw wrongly |
| `GRITANIMATE_DEV_URL` | a debug desktop build loads this page instead of the engine's |
| `GRITANIMATE_BACKEND_PORT` | the engine port the Vite server proxies `/api` and `/mcp` to |
| `GRITANIMATE_NO_SHELL` | `1` lets a frozen engine serve the page in a browser without the app |
| `GRITANIMATE_CLAUDE_BIN`, `GRITANIMATE_CODEX_BIN`, `GRITANIMATE_CURSOR_BIN`, `GRITANIMATE_ANTIGRAVITY_BIN`, `GRITANIMATE_GROK_BIN` | the path of that agent program, when it is installed but not found |
| `GRITANIMATE_AGENT_DIR` | the folder the agent tabs work in (default `Agent` in the data folder) |
| `GRITANIMATE_MCP_URL` | where `./gritanimate mcp` finds the engine's `/mcp` |
| `GRITANIMATE_MCP_AUTOSTART` | `0` stops `./gritanimate mcp` from starting an engine when none answers |

The engine listens on 127.0.0.1 only. `CLAUDE.md` lists the build variables and the ones the app sets for its own engine.

## First movie

Open the Home screen, choose New movie, add a Drawing from the Create button, and press Space. The manual walks through the rest.
