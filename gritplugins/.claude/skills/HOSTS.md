# Host app skills

Written by `python3 -I setup/hosts.py --family setup/family.spec.json` from the family spec (formadaptor's `family.json`) and `setup/hosts.side.json`; do not edit it by hand. The host list is also in `setup/hosts.json`. The spec both were last written from is kept as `setup/family.spec.json`; neither file carries its registry version, time or hash, so they change only when something they show changes.

## Hosts

The Grit apps that load GritPlugins extensions, public apps only.

| Host app | Spec id | Repository | Host API | MCP server | Host API from |
| --- | --- | --- | --- | --- | --- |
| GritCut | gritcut | zahranzarook/grit-studio | 1 | yes | the spec |
| GritEncode | gritencode | zahranzarook/grit-studio | 1 | yes | the spec |
| GritRaw | gritraw | zahranzarook/grit-studio | 1 | yes | the spec |
| GritConnect | gritconnect | zahranzarook/grit-studio | 1 | yes | side file |
| GritSpace | formmd | zahranzarook/grit-studio | 1 | yes | the spec |
| GritPDF | gritpdf | zahranzarook/grit-studio | 1 | yes | the spec |
| GritSkills | gritskills | zahranzarook/grit-studio | 1 | no | side file |
| GritSlides | formslide | zahranzarook/grit-studio | 1 | yes | the spec |
| GritDock | gritdock | zahranzarook/grit-studio | 1 | no | side file |
| GritFX | gritfx | zahranzarook/grit-studio | 1 | yes | the spec |
| GritPhoto | gritphoto | zahranzarook/grit-studio | 1 | yes | the spec |
| GritAudio | gritaudio | zahranzarook/grit-studio | 1 | yes | the spec |

## Copied skills

Skills copied byte for byte from the Grit apps' own repositories (`https://github.com/nodemode-dev/[repo]`, branch main), so an agent working in GritPlugins understands each host app it makes extensions for and can drive the app. They are not edited here: change a skill in its own repository, then fetch it again and update its commit in `setup/hosts.side.json`. Each folder keeps its name. `./formext agents sync` mirrors them to `.agents/skills`, and `./formext agents install` puts them in the user account with the formext skills.

| Skill | Host app | Source repository | Commit | Licence of the source |
| --- | --- | --- | --- | --- |
| `gritcut-mcp` | GritCut | `gritcut` | `8fc8639e8dbd3291f247c74a452eda59247e3056` | Apache-2.0 |
| `gritencode-harness` | GritEncode | `gritencode` | `f228f47e1e5234a404a676b462fdc31700c7904a` | Apache-2.0 |
| `gritraw-driving` | GritRaw | `gritraw` | `3d81df7455f43627deee426e8a7ad97adc14201b` | Apache-2.0 |
| `gritconnect-harness` | GritConnect (the family hub) | `GritConnect` | `6c6f54140d59d7c5ca219a9b549bb8ef4f892d2e` | GPL-3.0-only |
| `gritpdf-harness` | GritPDF | `gritpdf` | `859577b4645b2eecc3e85eabc79579f4f0a1394e` | Apache-2.0 |
| `gritslides-harness` | GritSlides | `gritslides` | `29786a4defb49f0ccb0304b53e5ff19cab8f8579` | Apache-2.0 |
| `gritfx-harness` | GritFX | `gritfx` | `b6dc607cf968c8234515b5ca59f53d3fadc12f46` | Apache-2.0 |
| `gritphoto-driving` | GritPhoto | `gritphoto` | `9a84f697ba5fee5a620b7188038decd0b11c2e5e` | Apache-2.0 |
| `gritaudio-harness` | GritAudio | `gritaudio` | `aa95abef437b54c14743788c4301c694ea2d4c40` | Apache-2.0 |
| `gritstudio-harness` | Grit Studio (installs and updates the apps) | `gritstudio` | `997d17431616e345f0525d495224605da536a39b` | GPL-3.0-only |

Left out on purpose: the skillsets (`*-skillset`, and `gritphoto-harness` and `gritraw-harness`, which are for changing an app's own code), `gritphoto-editing` (superseded by `gritphoto-driving`) and `gritphoto-colour-science`.

Host apps with no skill that teaches an agent to use them yet: GritSpace, GritSkills and GritDock (GritSpace: its only skill, contextual-compression, is about compression policy, not driving the app). For these, read the app's API page through the formext `docs` tool, pull its source with the `source` tool and read the files it names, and, when GritConnect is installed, use its `app_tools` (GritSpace has its own MCP server; GritSkills and GritDock have none).

The same copies can be taken from GritPlugins's own source store: `./formext cli source [app]` pulls an app's repository into the data folder (`sources/[repository]/`), and its `.claude/skills` there is the origin for a refresh.

To refresh: clone each repository with `git clone --depth 1 --filter=blob:none --sparse`, run `git sparse-checkout set --no-cone /.claude/ /.agents/ /.mcp.json /AGENTS.md /LICENSE`, copy the skill folders again, update the commits in `setup/hosts.side.json`, run `python3 -I setup/hosts.py --family setup/family.spec.json` and `./formext agents sync`.
