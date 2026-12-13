# Vendored GritSite engine crates

GritPublish builds `gritsite-core` from these crates to open `.fweb` projects. They are copied unedited from GritSite, Copyright 2026 NodeAgentc, Inc., licensed Apache-2.0 (`LICENSE` in this folder), which is compatible with GritPublish's GPL-3.0-only.

| Field | Value |
| --- | --- |
| Source | `gritsite/native/` in the Grit Studio repository |
| Version | 0.44.0 |
| Tree of `native/` | `0c506ce91e924af43e508233e954f17c0e1df7d6` |
| `crates/gritsite-model` | `3534f0882ca41fdfd0186f84d55def4ccf9dbc7e` |
| `crates/gritsite-engine` | `494bc9a4e7702878db10a35f4afb21e59bb9962d` |
| `crates/gritsite-export` | `c01100ba6283ec6e1663934138c395385ef283a3` |
| `crates/gritsite-core` | `01df9150a6045625c33a81317d78809953a66ce0` |
| Left out | `crates/gritsite-render` (its own workspace, a GPU renderer GritPublish does not use) and `target/` |

Tree hashes stay the same when GritSite's commits are re-signed, so they identify the source even though commit hashes change. To check: `git rev-parse <commit>:gritsite/native` must print the tree above.

To update, copy GritSite's `native/` (without `crates/gritsite-render` and `target/`) over this folder unchanged, keep `LICENSE`, update this table, stage the folder with `git add vendor/gritsite-native`, then run `./setup/install_compiler` (which runs `./gritpublish vendor --check`) and the engine CI job. Never edit files here; changes go to GritSite first.
