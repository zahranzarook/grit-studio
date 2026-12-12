# Family integration drafts

These files are data and proposals for other repositories. grittailor does not contain, copy or link any formcompiler or gritstudio code, script, workflow or schema file (both are GPL-3.0; grittailor is Apache-2.0). They are written from the contract descriptions, and they go into those repositories by their owners.

| File | Goes to | Owner action |
| --- | --- | --- |
| `apps-grittailor.json` | formcompiler `apps/grittailor.json` | proposed to formcompiler as that file, enabled, for Apple silicon, Intel Macs, Windows and Linux, with `apple` signing; this copy matches it. Repository `zahranzarook/grit-studio`, project extension `.ffbrc`, identifier `io.grittech.grittailor`, kind `garment`. |
| `catalogue-entry.json` | gritstudio_dev `catalog/products.json`, then gritstudio's copy | add the object; keep `id`, `name`, `kind`, `summary` and `identifier` identical to the registry entry and to `src-tauri/tauri.conf.json`. |
| `product-entry.json` | gritstudio_dev package and extension schemas (the `product` enum) | add `grittailor` to the enum if extension packs are wanted. No new kind or permission is requested. |
| `gof-handoff.md` | the gritsculpt owner | a proposal; no format change was made. Needs agreement before anything changes in `gof.json`. |
| `unreal-live-link.md` | whoever tries Unreal | how to point Unreal's USD Stage at the Live Link folder; untested against Unreal. |

What the app repository already provides for the compile contract (checked by `./build_app --dry-run`): `./grittailor install`, `install-desktop` and `desktop build [--config FILE]` and the same verbs in `grittailor.bat`, `src-tauri/tauri.conf.json` with the identifier, the `.ffbrc` file association, the sidecar and an empty updater key, `ci.yml` on `main` and `compile_v*` that is never cancelled there, a root `VERSION` file with `python3 setup/version.py check` for every version site, a CHANGELOG heading per version, `.claude/skills`, `.mcp.json`, LF and CRLF rules in `.gitattributes`, and the entitlements file for the unsigned-library sidecar. The packaged program answers `mcp` as its first argument over stdio (and `agents`), which is what an `agents.mcp_launch` of `["mcp"]` in the registry entry needs.

Not done here, because only the owner can: merging the registry entry in formcompiler, cutting the release's `compile_v` branch (gritstudio-build does it after the merge), the formcompiler build on the three operating systems, signing and notarization, and the gritstudio install and MCP connect.
