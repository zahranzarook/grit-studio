# Grit Studio

Extensions move through four places, each with one job:

| Place | Job |
| --- | --- |
| GritPlugins | makes, previews, checks, packages, signs and publishes extensions |
| Grit Studio | installs them (from the catalogue or a `.formpkg`), writes each app's `enabled.json`, and manages permissions and updates |
| the twelve host apps | load them in a sandboxed frame, show the Extensions menu and panel, ask for consent, and offer them to agents |
| grittech.io | lists them in the extensions index and serves the packages |

## GritPlugins and the apps

Run in App is the development path: GritPlugins writes `extensions/<product>/dev.json` in Grit Studio's folder and the app loads the folder directly, as a Development extension. The app finds the file itself; Grit Studio need not be running.

## GritPlugins and Grit Studio

Send to Grit Studio hands it a built package (through `gritstudio cli extension-install --path`, or by opening the file). Grit Studio checks it as it checks any package from a file, and installs it for its app. Manage in Grit Studio opens `gritstudio://extensions?product=<product>`.

## GritPlugins and grittech.io

Publish writes a submission folder with the package, its index entry (`gritstudio-extensions`, format 1, checked against the contract's schema), the publisher's public key and a README for the reviewer. The site's extensions index takes the entry; the package goes to `https://grittech.io/extensions/packages/<id>-<version>.formpkg`.

## GritPlugins, GritConnect and GritSkills

GritConnect is the family hub: one MCP server (`gritconnect mcp`) whose tools (`family_apps`, `suggest_app`, `app_tools`, `call_app`, `app_resources`, `read_app_resource`, `app_prompts`, `get_app_prompt`, `extensions_list`, `extension_command`, `demo_open`) reach every installed Grit app's own MCP server. An extension is tested live through it. It does not handle skills, and its family list does not include GritPlugins.

GritSkills views and installs the apps' released skills. It has no MCP server; its command line is `gritskills-cli`. Its catalogue does not list GritPlugins's own skills. GritPlugins's `family` command reports whether GritConnect and GritSkills are on this computer, and its `skills` command uses `gritskills-cli` when it is there, translating the ids that differ (GritSlides is `formslide` and Grit Studio is `gritstudio` in GritSkills).

## Source repositories

GritPlugins pulls an app's source (read-only, into its data folder) from `https://github.com/zahranzarook/[repository]`. The twelve hosts, Grit Studio and the registry:

| Id | App | Repository | Licence |
| --- | --- | --- | --- |
| gritphoto | GritPhoto | gritphoto | Apache-2.0 |
| gritcut | GritCut | gritcut | Apache-2.0 |
| gritaudio | GritAudio | gritaudio | Apache-2.0 |
| gritpdf | GritPDF | gritpdf | Apache-2.0 |
| gritslides | GritSlides | gritslides | Apache-2.0 |
| gritraw | GritRaw | gritraw | Apache-2.0 |
| formmd | GritSpace | GritSpace | Apache-2.0 |
| gritencode | GritEncode | gritencode | Apache-2.0 |
| gritfx | GritFX | gritfx | Apache-2.0 |
| gritconnect | GritConnect | GritConnect | GPL-3.0 |
| gritdock | GritDock | gritdock | Apache-2.0 |
| gritskills | GritSkills | gritskills | GPL-3.0 |
| gritstudio | Grit Studio | gritstudio | GPL-3.0 |
| registry | Form Extension Registry | form.ext-registry | Apache-2.0 |

Reading GPL source to learn an app's API is fine; copying its code into an extension puts the extension under the GPL.

## Hue

GritPlugins's hue is indigo `#4f6bff`, the colour farthest from every other app's hue in Grit Studio's `design/app-hues.json`.
