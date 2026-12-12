# Getting started

Install Node 22, Python 3.12 and Rust stable. Keep the extracted `gritsite/` folder intact, including its `.git` folder. Installation downloads the pinned frontend and backend packages and compiles the native engine.

```bash
cd gritsite
./gritsite install
./gritsite boot
```

On Windows use `gritsite.bat install` and `gritsite.bat boot`. The checked-in client configurations use the macOS/Linux launcher; Windows client settings must point to this checkout's absolute `gritsite.bat` path with argument `mcp`.

| Surface | Address |
| --- | --- |
| Vite editor | http://localhost:5240 |
| Vite preview port | http://localhost:5241 |
| FastAPI service | http://127.0.0.1:8240 |
| MCP Streamable HTTP | http://127.0.0.1:8240/mcp |

Use `./gritsite doctor` to inspect tool availability, installed dependencies, the core binary, the frontend build and occupied ports. `./gritsite install-core` compiles only the Rust workspace. `install-backend` and `install-frontend` update their respective dependencies.

For a single production-mode process:

```bash
./gritsite build
./gritsite serve
```

Open http://127.0.0.1:8240. This serves the built editor alongside its API. Bindings remain loopback-only.

The backend configuration template is `backend/.env.example`. Local files such as `.env`, project databases and dependency folders are ignored by Git. Set `GRITSITE_DATA_DIR` to a durable folder if the checkout will be replaced. Since v0.20.2 the backend removes its own temporary files in that folder (`assets/.stage-*.part`, `tmp/project-*.fweb`, `tmp/load-*.fweb`, `projects/.pending-*`) when they are more than 10 minutes old at start (`sweep_stale_temporaries` in `backend/app/assets.py`, called from the `main.py` lifespan); symlinks, directories, younger files, publication `.pending` directories and GritPublish's inbox are left alone. The default data location is `backend/data`.

Enable the editor's Agents switch before using MCP. Start the HTTP service first; `./gritsite mcp` proxies that running service and does not create another engine.
