# How GritBricks came from the template

GritBricks was started from FormAnything's app template, which writes a whole Grit app (launcher, engine, window, desktop shell, MCP server, skill packs, agent dock, check workflow and registry entry) under a new app's names. This page records what the template replaced, what GritBricks has replaced since, and how to check the result by hand.

## What the template replaced

Every name of the app is spelled one way everywhere, so each was a plain substitution:

| What | In GritBricks |
| --- | --- |
| Registry name, launcher, catalogue id | `gritbricks` |
| Display name | `GritBricks` |
| Environment prefix | `GRITBRICKS_` |
| Identifier | `io.grittech.gritbricks` |
| Window, preview and engine ports | 5410, 5411, 8410 |
| Kind, project file and summary | `bricks`, `.fblk`, and the summary in `apps/gritbricks.json` |

File names carry the registry name too (`gritbricks`, `gritbricks.bat`, `gritbricks_oc_install`, `backend/gritbricks_engine.py`, `apps/gritbricks.json`, the two skill packs). The dock module in `frontend/src/dock/` and the `LICENSE` were copied unchanged. Installed and built folders (`node_modules`, `venv`, `dist`, `target`, `src-tauri/engine`) are never copied or committed.

## What GritBricks replaced since

The template's starter kept a list of notes. GritBricks replaces it with its own work, written from `spec/`: the LDraw reader in `backend/app/ldraw/`, the parts library in `backend/app/library/`, part meshes in `backend/app/mesh/`, connectors in `backend/app/connect/`, the model in `backend/app/doc/` and its commands in `backend/app/cmd/`, and the library, parts, colours and settings routes. Each change is logged in the `HASHOUT_LOG.md` beside its code.

## Checking a checkout

```sh
./gritbricks_oc_install          # the engine venv and the window's packages
./gritbricks agents sync         # the manifest, the command reference and the mirrors
./gritbricks doctor              # exits 0
./gritbricks                     # boots the engine and the window
./gritbricks agents check        # exits 0
python3 kit/tools/formapp.py validate <folder>   # from a FormAnything checkout: no MUST failure
```

A command added to `backend/app/cmd/commands/` is followed by `./gritbricks agents sync` and the `HASHOUT_LOG.md` entry that says why.

## What GritBricks writes for itself

- Its own `README.md` sections and `CHANGELOG.md`. The icons in `src-tauri/icons` and `assets/app-icon/` are the owner's art and are never redrawn.
- Its `NOTICE.md` rows for every dependency it adds, the LDraw Parts Library's attribution, and the credit to the family apps it came from, which stays.
- The licence texts of what its installers ship, in `src-tauri/licenses/`, written again by `backend/venv/bin/python setup/collect_licenses.py` after a dependency or the lock files change.
- `notes_for_owner` in `apps/gritbricks.json`.
