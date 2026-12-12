---
name: contract-and-design
description: The catalogue contract and design tokens Grit Studio reads from gritstudio_dev. Use when a catalogue field, schema, product registry entry, fixture, token, icon or marker needs to change, or when gritstudio_dev's copies and Grit Studio's drift.
---

# contract-and-design

- `catalog/` (schemas, `products.json`, `schedule.json`, `apps/` caps, fixtures) is a copy of gritstudio_dev's at the version named in the copying commit. Change order: gritstudio_dev first (it runs the site and owns the registry), then copy the changed files here in one commit whose message names the gritstudio_dev version. Only the 24 apps in Grit Studio's registry have caps here; never copy content for apps gritstudio_dev has not announced.
- Grit Studio's registry ids differ from gritstudio_dev's for three apps and stay so (installs and state use them): `gritstudio` (gritstudio_dev `gritstudio`), `formslide` (`gritslides`), `gritskills` (`formskill`). The product id `formranker` is now `formbench`, the same as gritstudio_dev's.
- `design/` (`tokens.css`, `icons.json`, `markers.ts`) is Grit Studio's own since v0.56.0. The tokens carry gritphoto's vocabulary (the Grit apps' look: dark by default, the shared accent from `nodemode_ui_settings`, no scrollbars) with Grit Studio's older names mapped onto it; the website's `design/tokens.css` in gritstudio_dev is the site's look and is not copied either way.
- App icons are the owner's v3 set, dark and light, in `frontend/public/apps/<id>.webp` and `<id>-light.webp`; both are in every tile and the theme picks one.
