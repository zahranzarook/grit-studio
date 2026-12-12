# catalog

The one contract the site, the hub and any fork agree on. The site publishes these documents; the hub reads them; neither shares code with the other.

| File | What it is |
| --- | --- |
| `schema/apps.schema.json` | The app catalogue: each product, its state, and per channel its version and artifacts with size and SHA-256 |
| `schema/extensions.schema.json` | The extension index: packages by product and kind, each with a SHA-256, declared permissions and an optional publisher signature |
| `schema/package.schema.json` | The manifest inside a `.formpkg`, a zip the apps install through their own loaders; with API 1 it may carry `api`, `description`, `entry` and `contributes` (panels and commands) |
| `schema/enabled.schema.json` | `extensions/<product>/enabled.json`, written by Grit Studio under its root: the extensions each app loads |
| `schema/dev.schema.json` | `extensions/<product>/dev.json`, written by GritPlugins's Run in App: development extensions an app loads from a folder |
| `fixtures/apps.json` | A sample catalogue for development. gritcut is live with a stable (and two earlier stable releases in its `history`) and a beta, gritphoto is public with no release, gritaudio and the hub are prelaunch |
| `fixtures/extensions.json` | A sample index |
| `products.json` | The family registry: each product's id, name, kind, summary, identifier, repository, licence and project file. The site reads it to know which repositories to ask about. A new product is declared here |
| `schema/products.schema.json` | The registry's shape |

From Grit Studio 0.49.0 `products.json` follows formcompiler's registry (its 23 catalogue ids, names, identifiers and repositories): gritpdf, gritwriter, gritsheets, gritboard, gritsculpt, format and gritdock were added, the shelved formsim, formui and formapp and the separate formhub were taken out, and a `tools` group (Family tools) holds GritConnect, gritskills and GritDock. gritstudio_dev's copy should take the same change.

Field names are snake_case, following gritcut's release `manifest.json` (`minimum_os`, `sha256`, `bytes`), because gritcut's release shape is the template for the family.

A channel's release may carry `history`: earlier releases of that channel, newest first, each a full release with its own artifacts and hashes, so Grit Studio can offer older versions. The site fills it for stable from up to five earlier GitHub releases that have files. It is optional; a reader that does not know it ignores it.

Fixture hashes are the SHA-256 of each file name, not of a real file, and fixture documents carry `"fixture": true` so nothing mistakes them for a release.

A native package must carry a signature (`native: true` requires `signature`). Unsigned packages are for testing and install only with the hub's developer setting on.
