# Grit Studio

45 desktop apps for creative, office and AI work, from GRIT Technologies FZE LLC. One look across the set:
the Grit Matte, Grit Maroon and Grit Light themes, the lime accent and Manrope type from grittech.io.

Every app ships with full source. Each folder is a complete app with its own build instructions.

## Photo and design

| App | What it does | Folder | Licence |
| --- | --- | --- | --- |
| **GritPhoto** | Layered photo editor | `gritphoto/` | Apache-2.0 |
| **GritRaw** | Photo library and RAW developer | `gritraw/` | Apache-2.0 |
| **GritVector** | Vector illustration | `gritvector/` | Apache-2.0 |
| **GritLayout** | Page layout and print design | `gritlayout/` | Apache-2.0 |
| **GritBoard** | Reference boards for images and ideas | `gritboard/` | Apache-2.0 |
| **GritTexture** | 3D texture painting | `grittexture/` | Apache-2.0 |
| **GritDepth** | Depth maps, masks and 3D from pictures and video | `gritdepth/` | Apache-2.0 |
| **GritGen** | AI image, video, audio and 3D studio | `gritgen/` | Apache-2.0 |

## Video, audio and 3D

| App | What it does | Folder | Licence |
| --- | --- | --- | --- |
| **GritCut** | Video editor | `gritcut/` | Apache-2.0 |
| **GritFX** | Motion graphics and visual effects | `gritfx/` | Apache-2.0 |
| **GritAudio** | Audio editor and mixer | `gritaudio/` | Apache-2.0 |
| **GritEncode** | Media encoder and delivery | `gritencode/` | Apache-2.0 |
| **GritAnimate** | Animation studio | `gritanimate/` | Apache-2.0 |
| **GritSculpt** | 3D sculpting | `gritsculpt/` | Apache-2.0 |
| **GritRig** | 3D rigging | `gritrig/` | Apache-2.0 |
| **GritRender** | 3D product rendering | `gritrender/` | Apache-2.0 |
| **GritCAD** | 2D and 3D CAD | `gritcad/` | Apache-2.0 |
| **GritTailor** | Pattern making and garment simulation | `grittailor/` | Apache-2.0 |
| **GritAvatar** | Layered 2.5D character avatars | `gritavatar/` | Apache-2.0 |
| **GritPromo** | Promo films from your own media | `gritpromo/` | GPL-3.0 |
| **GritRecord** | Screen and camera recorder | `gritrecord/` | Apache-2.0 |

## Office and business

| App | What it does | Folder | Licence |
| --- | --- | --- | --- |
| **GritWriter** | Word processor | `gritwriter/` | Apache-2.0 |
| **GritSheets** | Spreadsheets | `gritsheets/` | Apache-2.0 |
| **GritSlides** | Presentations | `gritslides/` | Apache-2.0 |
| **GritPDF** | PDF editor | `gritpdf/` | Apache-2.0 |
| **GritSpace** | Notes, docs and wiki workspace | `gritspace/` | Apache-2.0 |
| **GritCite** | Research library and citations | `gritcite/` | GPL-3.0 |
| **GritPublish** | Check, package, sign and host GritSite sites | `gritpublish/` | GPL-3.0 |
| **GritAccounts** | Bookkeeping and business records | `gritaccounts/` | Apache-2.0 |
| **GritSite** | Website builder | `gritsite/` | Apache-2.0 |
| **GritSocial** | Write, voice and publish social posts | `gritsocial/` | GPL-3.0 |

## AI and developer

| App | What it does | Folder | Licence |
| --- | --- | --- | --- |
| **GritChat** | AI chat desktop | `gritchat/` | Apache-2.0 |
| **GritConnect** | Connects AI agents to the Grit apps | `gritconnect/` | GPL-3.0 |
| **GritCode** | Code and text editor with built-in agents | `gritcode/` | GPL-3.0 |
| **GritSkills** | Skill library for AI agents | `gritskills/` | GPL-3.0 |
| **GritMemory** | Long-term memory for AI agents | `gritmemory/` | GPL-3.0 |
| **GritNetwork** | See what apps and websites send over the network | `gritnetwork/` | Apache-2.0 |
| **GritBridge** | Grit nodes for ComfyUI | `gritbridge/` | Apache-2.0 |
| **GritPlugins** | Extension studio for the Grit apps | `gritplugins/` | GPL-3.0 |
| **GritBricks** | Brick model building with the LDraw parts library | `gritbricks/` | Apache-2.0 |
| **GritChem** | Chemical structure drawing | `gritchem/` | Apache-2.0 |

## Hub and utilities

| App | What it does | Folder | Licence |
| --- | --- | --- | --- |
| **Grit Studio** | Installs, updates and opens every Grit app | `gritstudio/` | GPL-3.0 |
| **GritDock** | One dock icon for every Grit app | `gritdock/` | Apache-2.0 |
| **GritConvert** | File viewers, batch image tools and desktop utilities | `gritconvert/` | Apache-2.0 |
| **GritLibrary** | Photo and media library | `gritlibrary/` | Apache-2.0 |

## Repository tools

- `tools/grit_app.py`, `tools/rebrand.py`: bring an app into the set (name, identifiers, icons, publisher).
- `tools/grit_theme.py`, `tools/grit_theme_rows.py`: add the Grit themes, accent and type.
- `tools/grit_mark.py`: put the Grit icon in the app window.
- `tools/cut_icon.py`, `tools/grit_icons.py`: cut the final icons from their renders, and put them everywhere an app shows an icon (app, installer, favicon, document, tray and catalogue icons).
- `brand/`: the Grit app icons (`brand/icons/`, from the renders in `brand/icons-src/`), logo, wordmark and fonts.

## Licences

Each app is open source under the licence in its folder (`LICENSE`), with its notices in `NOTICE` and the
third-party files beside it. Those files travel with every copy. Apps marked GPL-3.0 may be shared and changed by
anyone who receives them, under that licence.

Some apps can fetch optional AI models with their own terms, some of them non-commercial (depth models in
GritDepth, some image models in GritCut, PartField in GritRig). They are not included; each user downloads them
under the model's own terms. GritCAD's DWG support uses LibreDWG (GPL): include its source with any build that
contains it.
