# HASHOUT_LOG · design · gritstudio_dev

Living log for the shared design files: the tokens, the icon set and the build-time marker renderer that both the site and the hub interface use. Source files stay comment-free; what they would have said lives here.

Current build version: v0.80.1
Last updated: 2026-12-11 · v0.80.1 no design source changed (the version only); 2026-12-11 · v0.80.0 releases the entry headed "after v0.79.1" (heading left as written): the Form spectrum accent (#form-spectrum); 2026-12-10 · v0.79.1 no design source changed (the version only); 2026-12-09 · v0.79.0 app-hues.json gains GritAvatar #ff52a8, GritDepth #ff5e3d and GritSocial #4aa3ff from grittech.io's tokens (family add); no design source changed; 2026-12-09 · v0.78.1 no design source changed (the version only); 2026-12-08 · v0.78.0 no design source changed (the version only; the new place rows and boxes use existing tokens, in ../frontend/src/styles/portal.css); 2026-12-08 · v0.77.0 no design source changed (the version only); 2026-12-05 · v0.76.2 no design source changed (the version only); 2026-12-05 · v0.76.1 no design source changed (the version only); 2026-12-05 · v0.76.0 the hues of GritBricks, GritChem and GritRender (#group-9-hues); 2026-12-01 · v0.75.0 no design source changed (the version only); 2026-12-01 · v0.74.1 no design source changed (the version only); 2026-12-01 · v0.74.0 releases the entry headed "after v0.73.2" (heading left as written): app-hues.json is the only source of an app's colour (#hues-one-source); 2026-11-26 · v0.73.2 no design source changed (the version only); 2026-11-26 · v0.73.1 no design source changed (the version only); 2026-11-26 · v0.73.0 no design source changed (the version only; the Linux package field uses the existing `cv-field`, `field` and `fine` styles); 2026-11-25 · v0.72.0 no design source changed (the version only); 2026-11-25 · v0.71.8 no design source changed (the version only); 2026-11-25 · v0.71.7 no design source changed (the version only); 2026-11-23 · v0.71.6 no design source changed (the version only); 2026-11-23 · v0.71.5 no design source changed (the version only); 2026-11-23 · v0.71.4 no design source changed (the version only); 2026-11-22 · v0.71.3 releases the entry headed "after v0.71.2" (heading left as written): the key icon (#pf-key); 2026-11-22 · v0.71.2 no design source changed (the version only); 2026-11-22 · v0.71.1 releases the entry headed "after v0.71.0" (heading left as written): SubForm is GritCode, GritPublish, GritCAD and GritAnimate follow the owner's lines (#substrate); 2026-11-21 · v0.71.0 GritPublish in the registry, GritRecord spelled as the website does (#publisher-registry); 2026-11-20 · v0.70.2 no design source changed (the version only); 2026-11-20 · v0.70.1 no design source changed (the version only); 2026-11-20 · v0.70.0 no design source changed (the version only); 2026-11-20 · v0.69.0 releases the entry headed "after v0.68.0" (heading left as written): the family alignment (#family-align); 2026-11-19 · v0.68.0 no token or icon file changed (the version only); 2026-11-19 · v0.67.0 no token or icon file changed (the version only); 2026-11-19 · v0.66.0 no token or icon file changed (the version only; the gear for Preferences is drawn in the interface's markup, see the frontend log); 2026-11-11 · v0.64.1 no change (the version only); 2026-11-09 · v0.64.0 no token or icon change (the version only); 2026-11-10 · v0.63.6 GritRecord's icon in dark and light and its hue #ae75ec (#gritrecord); 2026-11-09 · v0.63.3 GritPlugins's real icon in dark and light (#formext-icon); 2026-11-07 · v0.63.0 GritPlugins's hue #4f6bff; 2026-11-06 · v0.61.0 formcompiler is no app, its hue removed; formranker keyed as formbench; 2026-11-06 · v0.59.0 app-hues.json; 2026-10-04 · scaffold

---

## after v0.79.1 · the Form spectrum accent, a soft tint on surfaces and full strength on small marks {#form-spectrum}
- refers-to: tokens.css :: `--form-spectrum`, `--accent-surface`, `--accent-surface-hover`, `--accent-mark` (`:root`), `:root[data-accent="spectrum"]` (`--accent-color`, `--accent-color-dim`, `--accent-color-hover`, `--accent-veil`, `--accent-veil-hover`, `--accent-surface`, `--accent-surface-hover`, `--accent-mark`, `--text-on-accent`), `:root[data-accent="spectrum"][data-theme="light"]` · ../frontend/HASHOUT_LOG.md#form-spectrum
- kind: feature
- logged: after v0.79.1 · 2026-12-11 EST

Grit Studio keeps its four looks (Match the system, Dark, Light, AMOLED Black); the family's 26 themes are for the other apps. What changes is the accent: the Form spectrum, the gradient of the Grit Studio mark, `linear-gradient(135deg, #5f7f34 0%, #83a94b 45%, #a6ff4d 100%)` (the family reference's `FORM_SPECTRUM`), is the default for new users and a choice beside the colour picker. Grit Studio is the only app with it.

Three variables carry the accent where it fills something: `--accent-surface` for surfaces with text on them (primary buttons, the pressed item of a segmented row, the active Preferences tab), `--accent-surface-hover` for their hover, and `--accent-mark` for small marks with no text (switches that are on, the update dot, the mini rail's busy dot, the side panel's drag edge, the stock progress bar). With a solid accent all three are `--accent-color`, so nothing changes for a saved colour. Under `data-accent="spectrum"` a surface is the spectrum under a veil of the theme's `--bg-tertiary` at 62% (50% on hover), a soft tint, and a mark is the spectrum at full strength. `--accent-color` stays a solid colour for text, borders and focus rings: the spectrum's violet `#8366fe` in Dark and AMOLED, `#6a4ce6` in Light (a darker violet, about 5.5 to 1 on the light panels). `--text-on-accent` is the readable ink for the tint as accentInk works it out: each stop mixed 38% into the dark `--bg-tertiary` (`#222127`, or `#141414` in AMOLED) has a relative luminance under 0.12, so white reads better than black on all of it; mixed into the light `#e2e0d8` each is above 0.4, so black.

## v0.76.0 · the hues of GritBricks, GritChem and GritRender {#group-9-hues}
- refers-to: app-hues.json :: `gritbricks`, `gritchem`, `gritrender` · ../frontend/markup.ts :: `hueRules` (read, unchanged)
- kind: content, follows #hues-one-source
- logged: v0.76.0 · 2026-12-05 EST

Three entries after GritCite's, the site's values (grittech.io `design/tokens.css`, 0.76.0 and 0.77.0, where the choice and its measurements are logged): GritBricks `#ffa040`, the orange brick on top of its icon, because its own accent `#9a7bd8` is another app's; GritChem `#f57e95`, the pink at the centre of its card; GritRender `#6687ff`, its blue blade lifted to read on the dark ground. The build writes one rule per entry, as for every app since #hues-one-source, so nothing else changes here.

## after v0.73.2 · app-hues.json is the only source of an app's colour {#hues-one-source}
- refers-to: app-hues.json :: `gritrecord`, `gritaccounts`, `gritcite` · tokens.css :: `--hue-hub`, `--hue-depth`, `[data-product="gritstudio"], [data-hue="gritstudio"]`, `:root, [data-product], [data-hue]` · ../frontend/markup.ts :: `hueRules` (see ../frontend/HASHOUT_LOG.md#hues-csp)
- kind: fix, supersedes the per-product rules of #hues, tokens.css · FormBench's hue, tokens.css · hues for the seven apps, tokens.css · the family ground and the product hues
- logged: after v0.73.2 · 2026-12-01 15:20 EST

Newer apps showed no colour in the installed window because their only colour was an inline style the window's CSP drops, and tokens.css had hand-written rules for the older apps only (the cause and measurements are in the frontend log). tokens.css no longer keys any product but the hub: the build writes one rule per app-hues.json entry. Removed from tokens.css: the dark `--hue-cut: #ffae2b; --hue-vis: #a98bf0; --hue-wav: #1fe5c0;`, the light `--hue-cut: #a86400; --hue-vis: #6a48c9; --hue-wav: #00806a;`, the three blocks `[data-product="gritcut"] { --hue: var(--hue-cut); }` (and gritphoto, gritaudio), and the 24 one-line rules from `[data-product="gritraw"] { --hue: color-mix(in oklab, #5cb8ff calc(100% - var(--hue-depth)), #000); }` to `[data-product="formbench"] { --hue: color-mix(in oklab, #f97316 calc(100% - var(--hue-depth)), #000); }`, including formhub `#8794ff`, formapp `#61e8a0`, formsim `#b6c2d6` and formui `#f2a3ff`, which are no products. The hub keeps its own rule (`--hue-hub`, ink colour), now also on `[data-hue="gritstudio"]` (the dock's own tile), and `--hue-wash`, `--hue-line` and the glows are re-derived on `[data-hue]` as on `[data-product]`.

What changes on screen besides the eleven apps getting their colour: GritCut, GritPhoto and GritAudio are unchanged in dark; in light they now mix 42% toward black like every other app instead of the hand-picked `#a86400`, `#6a48c9`, `#00806a` (a little darker: oklab L 0.47 to 0.40, 0.43 to 0.36, 0.45 to 0.41). Seven older apps had a tokens.css value that differed from app-hues.json and the site, and now show app-hues.json's: GritPDF `#ff5f6d` to `#ff5d7a`, GritSheets `#4fd18b` to `#3ecf8e`, GritBoard `#ffb347` to `#c9a27a`, GritSculpt `#c9a0ff` to `#f7d08a`, GritChat `#f0883e` to `#e6c34a`, GritDock `#a0aec0` to `#e08bd8`, FormBench `#f97316` (orange) to `#5ee0e0` (cyan). No value in app-hues.json changed for them.

The site's new hues (grittech.io `design/tokens.css`, 1 December): GritAccounts `#9a8cff` and GritCite `#ff7f66` added, GritRecord `#ae75ec` to `#b06cf0`. Still differing from the site, left as they are: formext `#4f6bff` here, `#bca8fd` on the site (#formext-hue chose GritPlugins's own accent); the site also overrides its base hues per theme for twelve apps (dark gritraw `#60a5fa`, gritlayout `#f472b6`, gritvector `#fb923c`, gritfx `#e879f9`, gritencode `#f87171`, gritlibrary `#a3e635`, gritslides `#bef264`, grittexture `#fda4af`, gritsite `#38bdf8`, gritconnect `#7dd3fc`, gritpdf `#fb7185`, gritdock `#c4b5fd`; and a fixed light value for each) and uses `--hue-cut #fbbf24`, `--hue-vis #a78bfa`, `--hue-wav #2dd4bf` in dark with a 48% light depth; Grit Studio mixes its base values with 42%.

---

## after v0.71.2 · a key icon for Preferences, Keys {#pf-key}
- refers-to: design/icons.json :: `pf-key`
- kind: feature
- logged: after v0.71.2 · 2026-11-22

Hand-drawn in the set's own 24 px grid and stroke: a ring and a shaft with two teeth, `currentColor`, used for the Keys tab and section head.

## after v0.71.0 · SubForm is GritCode; GritPublish, GritCAD and GritAnimate follow the owner's words {#substrate}
- refers-to: catalog/products.json :: `gritcode` (was `subform`), `gritpublish`, `gritcad`, `gritanimate` · catalog/apps/gritcode.json (git mv from subform.json), gritmemory.json · catalog/schedule.json :: Group 7 · design/app-hues.json :: `gritcode`, `gritpublish` · frontend/public/apps/gritcode.webp, gritcode-light.webp, frontend/public/heroes/gritcode.webp, gritcode-light.webp (git mv) · frontend/markup.ts :: `CATEGORY` · LICENSES.md :: the GritPublish icon row
- kind: change
- logged: after v0.71.0 · 2026-11-21

The owner: "SubForm should be renames GritCode and the app name should just be called Substrate.app and it is instead of vs code as Grit Studio code/text editor that is agentically integrated".

- `subform` becomes `gritcode` everywhere it was a key: the registry entry (name GritCode, identifier `ai.io.grittech.gritcode`, repository zahranzarook/grit-studio, `alt_of` VS Code, the note and summary the owner gave; the summary keeps "several ... at once" from the old one, which the new sentence would have lost), the app page file and its id, name and repository, the 28 November schedule entry, the hue key (same `#a077e0`), the icon and hero files. GritMemory's page says its panel lives in GritCode. The page's lede says the installed app is called Substrate; no other page shows an installed application's own name. On the Apps page it sits in Code Editor Apps beside GritPlugins. The install, run and agent commands on its page (`./subform`, `subform_oc_install`, `SUBFORM_PORT`) and the `/media/subform/` screenshot paths are the repository's and the website's own names and were left as they are; they change when those do.
- GritPublish: licence GPL-3.0-only (its LICENSE file, so the icon row in LICENSES.md says so too), hue `#5fe07a` (the owner's choice, so its tile is no longer the default colour), `alt_of` Wix and Squarespace, the owner's note and summary; still `in-development`.
- GritCAD: `alt_of` AutoCAD, SolidWorks and Rhino. GritAnimate: the owner's summary; `alt_of` stays Procreate Dreams.

`catalog/` is a copy of gritstudio_dev's contract: the same changes belong there (and on the website) so the next copy does not undo them.

## v0.71.0 · GritPublish's icon, and each app's "Instead of" line follows its repository {#abouts-and-publisher-icon}
- refers-to: frontend/public/apps/gritpublish.webp, gritpublish-light.webp; catalog/products.json :: `alt_of` of gritconvert, gritsite, gritlayout, gritlibrary, formslide, grittexture, gritsculpt; `summary` of gritpublish; LICENSES.md :: the GritPublish icon row
- kind: fix
- logged: v0.71.0 · 2026-11-21

The owner, on seeing a supporter's On the way tiles: GritConvert is not an original, GritSite stands in for Figma, Framer and Webflow, "look at their repo abouts to see", and GritPublish is an original tied to GritSite for publishing sites, with its icons attached. The registry's `alt_of` was compared with the About line of every public app's repository on GitHub on 21 November and brought in line where it had fallen behind: GritConvert (QuickLook, HandBrake and Permute; it had none, so a supporter's tile called it an original), GritSite (Figma, Framer and Webflow), GritLayout (InDesign and Affinity), GritLibrary (Apple Photos and Adobe Bridge), GritSlides (PowerPoint, Keynote and Google Slides), GritTexture (Substance 3D Painter), GritSculpt (Nomad Sculpt and ZBrush). The registry keeps its own "and" where the About lines write "&". GritAudio keeps its note ("No standard app existed, so we built one") although its About says "instead of 13 different audio apps": that line was the owner's own and he named only the two. The private apps' lines could not be compared. GritPublish's icons are the owner's 1024 px tiles scaled with Lanczos to 256 px WebP with alpha at quality 90, as GritRecord's were; it has no entry in `app-hues.json` yet, so its name takes the default colour. The website's copy of the registry should take the same lines.

## v0.71.0 · GritPublish is in the registry, GritRecord is written as the website writes it {#publisher-registry}
- refers-to: catalog/products.json :: `gritpublish`, `gritrecord`
- kind: fix
- logged: v0.71.0 · 2026-11-21

The schedule lists `gritpublish` for 22 November but the registry did not, so the tile showed the bare id. The website's entry is copied as the website writes it (GritPublish, status `in-development`, no icon file) at the position the website has it, after SubForm; with no icon file the page already writes the empty icon span other unreleased apps use, and the app hue falls back to the default. `gritrecord` was already in the registry as "GritRecord"; only its `name` is now "GritRecord", the website's spelling. The other schedule ids the registry lacks (`gritstudio`, `gritslides`, `formskill`) are not missing: Grit Studio's code maps them to `gritstudio`, `formslide` and `gritskills`. The rest of the `gritrecord` entry (note, minimum systems) still differs from the website's and is left as it was. The existing tests that read the registry pass unchanged (no test counts the products). The registry now holds 37 products.

## The family alignment of 2026-11-20 {#family-align}
- refers-to: design/tokens.css :: `--text-on-accent`, `--font-ui`, `--font-mono`, the `--z-*` scale · frontend/src/styles/main.css :: `html[data-font="fallback"]`
- kind: decision
- logged: after v0.68.0 · 2026-11-20

The family's design pass (one visual language, GritPhoto's token names and Studio Dark's values; DESIGN_W7.md) found 53 names shared with GritPhoto's `tokens.css` and 8 of them with another value. Surfaces, text, borders and radii were already GritPhoto's in dark, light and AMOLED, so nothing there moved. Three of the 8 take GritPhoto's value: `--text-on-accent` `#fff` (the same colour), `--font-ui` and `--font-mono` (GritPhoto's lists, word for word). No owner decision in this log covers the fonts; the 2026-10-04 decision (a neutral hub, one hue per product) is about colour and is kept as it was, with the accent the ink colour. The five others are the z-index scale and stay ours, as the family's decision says: `--z-raised` 100 (GritPhoto 8), `--z-chrome` 300 (100), `--z-overlay` 600 (50000), `--z-toast` 800 (3000), `--z-debug` 1000 (100000); moving them would reorder what stacks over what. The alias layer (`--ground`, `--pane`, `--ink` and the rest) stays. The base font size stays 13px.

What a person sees: on macOS the hub's text is now the system's San Francisco, as GritPhoto's is; on Windows and Linux Inter still comes before Segoe UI and the system font. The bundled Inter file and the wait for it before the first frame (`frontend/public/prepaint.js`) are unchanged. When Inter is not ready in time, `html[data-font="fallback"]` keeps the same order with the metric-matched "Inter Fallback" in Inter's place, so the fallback no longer puts Arial's metrics before San Francisco on macOS.

Measured in headless Chromium on Linux at the hub's window size, 1180 by 760, with the browser fixture, every view (Home, Apps, Updates, Files, Fonts, Stock and templates, Extensions, Learn) in dark and light before and after: only text pixels changed (12,687 to 37,374 per view, in the text of the sidebar, the top bar and the page, x 47 to 1140), because on this machine `-apple-system` resolves to the system's Inter rather than the bundled variable file; no surface, border or colour moved. Every resolved token on `:root` is the same before and after except `--font-ui`, `--font-mono` and the body's font. A cold load at 4x CPU throttle, recorded frame by frame, gave the same sequence before and after: one white frame captured on the empty tab as the recording began (before the document arrived, the same in both), then `#111111` and then the finished Studio Dark window; no frame in another palette. Not seen on macOS or Windows.

## AMOLED Black tokens {#amoled}
- refers-to: design/tokens.css :: :root[data-oled]
- kind: decision
- logged: v0.65.0 · 2026-11-19

The family's AMOLED Black profile in Grit Studio's own names, which are the gritphoto names: `--bg-primary` and `--bg-secondary` are `#000000` (a black pixel is off on an OLED screen, so panels are told apart by borders alone), `--bg-tertiary` `#141414` (inputs, menus and selected rows use it as their only fill and would vanish at black), `--border-color` `#262626`, `--border-light` `#3a3a3a`, text `#ededed`, `#a6a6a6`, `#858585` (17.9, 8.6 and 5.7 to 1 on black). `--bg-hover` and `--border-soft` go to 10% and 12% white because the usual 6% and 8% are too close to black to read. The accent is not touched. The rule hangs on `data-oled`, never on the theme id, so another OLED profile needs only the flag. The shell's own surface tokens are in frontend/src/styles/portal.css (frontend/HASHOUT_LOG.md#amoled).

---

## GritRecord's icon and hue {#gritrecord}
- refers-to: frontend/public/apps/gritrecord.webp, gritrecord-light.webp; design/app-hues.json :: gritrecord; LICENSES.md :: the GritRecord icon row
- kind: decision
- logged: v0.63.6 · 2026-11-10

GritRecord joins the products as `gritrecord`, in development. Its icons are the owner's GritRecord app tiles (`gritrecord_icon_dark.png` on the dark tile, `gritrecord_icon_light.png` on the light tile), scaled from 1024 px to 256 px RGBA WebP like every other `apps/` icon (5.4 and 6.5 KB). Its hue is `#ae75ec`, the violet of the waveform in its own tile, sampled from the dark icon. grittech.io's `design/tokens.css` should key the same value so the hub, the site and the app agree.

---

## GritPlugins's icon {#formext-icon}
- refers-to: frontend/public/apps/formext.webp, formext-light.webp; LICENSES.md :: the GritPlugins icon row
- kind: fix
- logged: v0.63.3 · 2026-11-09

v0.63.0 took GritPlugins's icon from its `src-tauri/icons/icon.png` when that file still held the placeholder (a flat, upright puzzle piece on a dark tile), and used the same dark picture for `formext-light.webp`, so the family row, Apps and the sidebar showed a GritPlugins no other place shows. Both files are now the owner's artwork that GritPlugins ships (its README and `assets/app-icon/`): the tilted puzzle piece, on the dark tile for `formext.webp` and on the light tile for `formext-light.webp`, from the 1024 px originals scaled to 256 px RGBA WebP like every other `apps/` icon (6.5 and 7.7 KB beside gritphoto's 6.6 KB). Nothing reads the files differently.

---

## GritPlugins's hue {#formext-hue}
- refers-to: design/app-hues.json :: formext
- kind: decision
- logged: v0.63.0 · 2026-11-07

GritPlugins joins the products as `formext`; its hue is `#4f6bff` (indigo), the accent GritPlugins itself uses (`zahranzarook/grit-studio` `frontend/src/styles/tokens.css`), chosen there as the candidate farthest from every other app's hue. grittech.io's `design/tokens.css` keys the same value, so the hub, the site and the app agree.

## formcompiler is not an app {#formcompiler-not-app}
- refers-to: app-hues.json
- kind: decision
- logged: v0.61.0 · 2026-11-06

formcompiler is the repository that builds and releases the family, never downloaded or installed, so its hue is removed from app-hues.json. tokens.css and icons.json never carried a formcompiler entry.

---

## FormBench product id {#formbench-id}
- refers-to: app-hues.json :: formbench · tokens.css :: [data-product="formbench"]
- kind: decision
- logged: v0.61.0 · 2026-11-06

The product id formranker becomes formbench to match the signed catalogue and the canonical name FormBench. Only the key and selector change; the colours (#5ee0e0 in app-hues.json, #f97316 in tokens.css) are untouched. gritstudio and formslide stay as Grit Studio's catalogue ids (Grit Studio and GritSlides). icons.json and markers.ts hold no product ids or icon file names, so they are unchanged.

---

## v0.59.0 · each app's colour {#hues}
- refers-to: design/app-hues.json · frontend/markup.ts :: hue
- kind: decision
- logged: v0.59.0 · 2026-11-06

grittech.io colours each app's name suffix (GritRaw blue, GritLibrary green, GritSlides lime, GritAudio teal...). The colours were read from the built site in a browser (computed colour of every `.app-suffix`; most are oklab), converted to sRGB hex so WebKit before oklab support renders them, and keyed by Grit Studio's ids; Grit Studio itself is the site's cream `#f3ebe3`. The v3 icons share one gradient family, so a colour sampled from the icons would not tell the apps apart.

---

## Org-navi-map

```
design/
├── tokens.css      every colour, size, type and z value for the site and the hub
├── icons.json      the icon set: 24-unit grid, stroke or fill, plus three wide motifs
├── markers.ts      build-time renderer for %icon:%, %fact:% and @include markers
└── package.json    marks the folder as ES modules for Vite's config loader
```

---

## Table of contents

- [tokens.css](#tokens)
- [icons.json](#icons)
- [markers.ts](#markers)

---

## tokens.css {#tokens}

### tokens.css · gritphoto's vocabulary, the family's names mapped onto it
- refers-to: tokens.css :: `--accent-color` to `--ctl-xl`, `--ground` to `--focus`, `--radius-s`, `--radius-m`, `--radius-l`, `--z-prefs-wire`, `--z-prefs-tab`, `--z-prefs-port`
- kind: decision
- logged: Grit Studio v0.56.0 · 2026-11-06

Grit Studio's copy of the tokens now carries gritphoto v1.99.7's vocabulary with gritphoto's values: `--bg-primary/secondary/tertiary/input/hover/scrim`, `--border-color/light/soft`, `--text-primary/secondary/muted/on-accent`, `--accent-color` (#f97316) with `-dim` and `-hover`, `--danger-fill/soft`, `--radius-xs` to `--radius-xl`, `--space-1` to `--space-7`, `--shadow-sm/md/lg/window`, `--fs-11` to `--fs-14`, `--ctl-sm` to `--ctl-xl`. Dark is gritphoto's Studio Dark, light is its "Light" profile (the light block overrides the surfaces, lines, text, hover, scrim and the two light shadows, as gritphoto's `body.theme-light` does). The older names stay, as aliases: `--ground`, `--inset`, `--pane`, `--float`, `--control` (and hover and press, mixed from `--bg-tertiary` and `--text-primary`), `--edge`, `--edge-strong`, `--ink` and its two softer steps, `--on-ink`, `--fault` (gritphoto's `--danger-soft` in dark, the old red in light), `--veil`, `--bar-veil`, `--focus` (the accent), and the radii `--radius-s/m/l` (6, 10, 12 now, from 6, 10, 16). Spacing `--sp-*`, type `--fs-xs` to `--fs-hero`, the product hues and the glow tokens are untouched. The light block still keys on `:root[data-theme="light"]`, not gritphoto's `body.theme-light`, because Grit Studio's prepaint sets the attribute. The site (gritstudio_dev's copy) has not taken these lines; this copy now differs from it, and the change belongs in gritstudio_dev first, per `CLAUDE.md`, before the next sync.

### tokens.css · three layers for the Preferences rail, wire and port
- refers-to: tokens.css :: `--z-prefs-wire`, `--z-prefs-tab`, `--z-prefs-port`
- kind: explainer
- logged: Grit Studio v0.56.0 · 2026-11-06

GritPhoto names its Preferences layers `--z-base` (wire), `--z-raised` (tabs) and `--z-selected` (port) on its own scale. Grit Studio's scale has other numbers, so the three are named for what they do and mapped: wire on `--z-base`, tab on `--z-raised`, port on `--z-raised` plus 1. They only order the children inside the dialog; the dialog itself is in the top layer.

### tokens.css · FormBench's hue
- refers-to: tokens.css :: [data-product="formbench"]
- kind: decision
- logged: Grit Studio v0.50.1 · 2026-10-25

FormBench (then named FormRanker) joins formcompiler's registry (formcompiler 0.4.4) as the desktop app from 0.7.0, so it joins Grit Studio's catalogue in Family tools; its hue is the orange of FormBench's own badge, #f97316. Its icon was already in `frontend/public/apps/formbench.webp` from v0.49.0. gritstudio_dev's copy should take the same line.

### tokens.css · hues for the seven apps added to the catalogue
- refers-to: tokens.css :: [data-product="gritpdf"], gritwriter, gritsheets, gritboard, gritsculpt, format, gritdock
- kind: decision
- logged: Grit Studio v0.49.0 · 2026-10-25

Grit Studio 0.49.0 follows formcompiler's registry, so these seven products appear in its lists; each gets a `--hue` like the others (it colours accents; the tiles themselves are now the apps' own icons). The hues for formhub, formsim, formui and formapp stay, unused, so gritstudio_dev's copy and this one differ only by additions. gritstudio_dev's copy should take the same lines.

### tokens.css · one file for both sides
- refers-to: tokens.css :: the whole file
- kind: rationale
- logged: v0.1.0 · 2026-10-04

The plan said one tokens file per side. One shared file is stricter: the site and the hub cannot drift. Each side's `main.css` imports it by relative path, and each Vite config allows the `design` folder.

### tokens.css · the family ground and the product hues
- refers-to: tokens.css :: `--ground` to `--focus`, `--hue-*`
- kind: rationale
- logged: v0.1.0 · 2026-10-04

The owner's decision of 2026-10-04: a neutral family ground with one hue per product. gritcut keeps its amber `#ffae2b`; gritphoto is an off-purple `#a98bf0`; gritaudio is a neon teal-green `#1fe5c0`. The hub has no hue of its own: its accent is the ink colour, so the three product hues are the only colour on a screen and always mean a product. The light profile darkens each hue (`#a86400`, `#6a48c9`, `#00806a`) so text in a hue stays readable on a light ground.

### tokens.css · --hue, --hue-wash, --hue-line
- refers-to: tokens.css :: the `[data-product]` rules and the last rule
- kind: warning-context
- logged: v0.1.0 · 2026-10-04

`data-product="gritcut"` on any element sets `--hue` for its subtree. `--hue-wash` and `--hue-line` are derived with `color-mix`, and a custom property that references another is resolved on the element that declares it, then inherited as a value. Declared only on `:root` they would stay the hub's colour everywhere. So they are declared on `:root, [data-product]`: every element that sets a hue re-derives them. Removed while writing:

```css
  --hue-wash: color-mix(in srgb, var(--hue) 14%, transparent);
  --hue-line: color-mix(in srgb, var(--hue) 42%, transparent);
```

These two lines sat inside `:root` and were moved to the shared rule at the end of the file for the reason above.

### tokens.css · the z-index layer scale
- refers-to: tokens.css :: `--z-base` to `--z-debug`
- kind: explainer
- logged: v0.1.0 · 2026-10-04

The only place a stacking number may appear. Components use `var(--z-name)`; within a layer `calc(var(--z-name) + n)` with n under ten.

| Token | Value | What belongs there |
| --- | --- | --- |
| `--z-base` | 0 | normal flow |
| `--z-raised` | 100 | controls that sit above a clickable row, hover and focus lifts |
| `--z-sticky` | 200 | the site's top bar, pinned rows |
| `--z-chrome` | 300 | the hub's rail and title bar |
| `--z-dropdown` | 400 | menus and selects |
| `--z-scrim` | 500 | the backdrop behind a dialog |
| `--z-overlay` | 600 | dialogs and full-window sheets |
| `--z-popover` | 700 | popovers opened from inside an overlay |
| `--z-toast` | 800 | notifications |
| `--z-tooltip` | 900 | tooltips and the skip link |
| `--z-debug` | 1000 | development only |

Anything that must escape its container renders into an overlay root that is a direct child of `body`. The site has none yet. The hub has `#overlay-root` and `#toast-root`.

### tokens.css · font weights
- refers-to: tokens.css :: `--weight-*`
- kind: explainer
- logged: v0.1.0 · 2026-10-04

Inter is a variable font, so the weights are chosen values (420, 560, 640), not the named steps. They only take effect when Inter is the font in use; the fallback rounds them.

---

## icons.json {#icons}

### icons.json · pf-interface, pf-user, pf-about, pf-fold, pf-close
- refers-to: icons.json :: `pf-interface`, `pf-user`, `pf-about`, `pf-fold`, `pf-close`
- kind: decision
- logged: Grit Studio v0.56.0 · 2026-11-06

Five stroke icons for the Preferences rail, card heads, fold button and close button. Their shapes follow gritphoto v1.99.7's `pfInterface`, `pfFold` and `close` in `frontend/src/ui/icons.ts`; gritphoto's circles and rectangles were rewritten as path commands because this format has only `paths`. `pf-user` and `pf-about` are new (gritphoto has no Account or About card). They draw at the format's stroke width of 1.75, not gritphoto's 1.6, since `markers.ts` fixes it. The General card reuses `settings`, Apps reuses `apps`, Catalogue reuses `book`, and the card chevrons reuse `chevron-down`.

### icons.json · format
- refers-to: icons.json :: every entry
- kind: explainer
- logged: v0.1.0 · 2026-10-04

Each icon is `{ paths, fill?, viewBox? }`. Without `fill` it is drawn as a 1.75 stroke in `currentColor` with round caps and joins; with `fill: true` its paths are filled with `currentColor`. The default view box is `0 0 24 24`. All were drawn by hand for this build; none comes from an icon set, so there is nothing to attribute.

### icons.json · icons carried from gritcut_studio
- refers-to: icons.json :: `arrow-right` to `chevron-down`, twenty-five entries on one line each
- kind: warning-context
- logged: v0.3.0 · 2026-10-04

Added for gritcut's pages, copied from gritcut_studio's `icons.json` under their own names (`code` there is the same drawing as `source` here). gritcut_studio's NOTICE credits only the GitHub mark to a third party, and that mark was not copied: `%icon:github%` became `%icon:source%`, and the Windows logo became `%icon:laptop%`. Open point: gritcut's own NOTICE says its timeline glyphs derive from Lucide (ISC). Whether any of these twenty-five do was not established; if so, Lucide's notice belongs in `NOTICE`. The paragraph above about all icons being drawn for this build applies to the first nineteen only.

### tokens.css · a tile is lifted and glows in its app's colour
- refers-to: tokens.css :: `--shadow-tile` (both themes), `--glow`, `--glow-soft` in the `:root, [data-product]` rule
- kind: rationale
- logged: v0.14.0 · 2026-10-06

The owner's instruction of 2026-10-06: remove the telltale signs of a generated interface, naming the tile highlight; a tile should have a drop shadow and a glow in its app's colour. Until now a chosen or product tile was marked the way such interfaces usually are: a coloured stripe along one edge of a rounded card, or a thin coloured outline. Both are gone, from the hub and the site.

The rule now: a tile sits on `--shadow-tile`, a real drop shadow (a tight contact shadow and a wide soft one, lighter in the light theme). A tile that is chosen, available, or the visitor's own platform adds `--glow`, two layers of the product's hue mixed toward transparent, one close and one wide and low. Under the pointer a tile takes `--glow-soft`. The glow is derived with `color-mix` from `--hue`, so it is declared in the same rule as `--hue-wash` and follows whatever `data-product` sets: amber for gritcut, violet for gritphoto, teal for gritaudio, the ink colour for the hub itself. No tile carries a coloured stripe or a coloured outline any more; a new one should not either.

### tokens.css · tokens for gritcut.studio's design
- refers-to: tokens.css :: `--black` to `--shadow-frame`, `--z-behind`, and `--paper`, `--paper-edge`, `--rail-dark`, `--rail-ink` in the light profile
- kind: explainer
- logged: v0.4.0 · 2026-10-05

Added so gritcut.studio's ported stylesheet has no colour of its own. `--footage-*` and `--shade-*` are text and gradients laid over video, the same in both themes because footage does not change with the theme. `--paper*`, `--rail-*` and `--card-light*` are the band the in-depth story sits on: in dark they point at the family's own surfaces; in light the paper is the warm off-white gritcut.studio uses. The two shadows are gritcut.studio's without its amber glow, because a token on `:root` cannot follow a product's hue. `--z-behind` (-1) joins the layer scale for a background drawn behind its own section's content inside an isolated stacking context, which is the only place it is used.

### markers.ts · a partial may include a partial
- refers-to: markers.ts :: the `include` loop at the top of renderMarkers
- kind: warning-context
- logged: v0.4.0 · 2026-10-05

Includes are now resolved in up to four passes. `gritcut-home.html` includes `gritcut-get.html`, and with a single pass the inner marker was left in the page; the build refused it ("unresolved marker"), which is the guard working. Four levels is a ceiling against a partial that includes itself. The earlier sentence "Partials are not nested" no longer holds.

### markers.ts · data-nav and data-nav-exact
- refers-to: markers.ts :: the two `data-nav` replacements in renderMarkers
- kind: explainer
- logged: v0.3.0 · 2026-10-04

`data-nav="/gritcut/"` marks a link current on that page and every page under it, so the top bar shows gritcut as current across gritcut's seven pages. `data-nav-exact` marks a link current only on its own page; the row of links across a product's pages uses it. The two patterns cannot match each other's attribute, so their order does not matter. Both attributes are removed from every link.

### icons.json · mark and gritstudio
- refers-to: icons.json :: `mark`, `gritstudio`
- kind: explainer
- logged: v0.1.0 · 2026-10-04

The family mark is three bars of falling length: a track, a layer, a wave, the three editors. In one colour it is the `mark` icon. In the site's top bar and the favicon each bar takes its product's hue, which is why the top bar carries its own inline SVG with a class per bar rather than the `%icon:mark%` marker.

### icons.json · motif-gritcut, motif-gritphoto, motif-gritaudio
- refers-to: icons.json :: the three `motif-*` entries
- kind: explainer
- logged: v0.1.0 · 2026-10-04

Wide decorative strips (view box `0 0 160 40`) shown at the trailing edge of a product row: clips on two tracks, three stacked layers, a waveform. The waveform's 32 bars were generated once from a sine product and pasted in; they are data, not code.

---

## markers.ts {#markers}

### markers.ts · renderMarkers
- refers-to: markers.ts :: renderMarkers
- kind: explainer
- logged: v0.1.0 · 2026-10-04

Runs on each page at dev and build time, in this order: `<!-- @include file -->` is replaced by the file from the side's `chrome/` folder; `%icon:name%` or `%icon:name:classes%` by the inline SVG; `%fact:key%` by the value from the facts file (keys may contain dots, as in `gritcut.summary`); `__CANONICAL__` by the page's address; `<html lang="en"` gains `data-page`; a link whose `data-nav` equals the page's path gains `aria-current="page"` and every `data-nav` is removed. Includes come first so markers inside a partial are resolved too. Partials are not nested.

### markers.ts · the unresolved-marker check
- refers-to: markers.ts :: the `left` match at the end of renderMarkers
- kind: warning-context
- logged: v0.1.0 · 2026-10-04

Any marker left after rendering fails the build with the page's name. This is what stops a template token reaching a visitor: an unknown icon or fact throws at its replacement, and a malformed marker is caught here.

### markers.ts · the .ts extension on imports of this file
- refers-to: site/frontend/vite.config.ts and hub/frontend/vite.config.ts :: the import of `markers.ts`
- kind: rationale
- logged: v0.1.0 · 2026-10-04

Vite 8 warns that its native config loader needs a file extension on relative imports and ES module syntax declared by the nearest `package.json`. Hence the `.ts` in the import, `allowImportingTsExtensions` in each `tsconfig.json`, and `design/package.json` with `"type": "module"`.
