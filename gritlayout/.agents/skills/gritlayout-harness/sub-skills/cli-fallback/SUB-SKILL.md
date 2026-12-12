---
name: cli-fallback
description: "Uses the GritLayout command line when the MCP server is not connected: make, templates, export and the intake tool from a shell in the gritlayout folder."
---

# CLI fallback

## Purpose

Produces the same layouts without MCP, from a shell, and hands back file paths.

## Preconditions

A shell in the gritlayout repository folder after `./gritlayout install` (Windows: `gritlayout.bat`). The CLI runs its own layout core: the window does not need to be open.

## Procedure

1. List templates: `./gritlayout templates` (filter with `--category ad`, `--kind web-landing`, `--q menu`; `--json` for machine output; `./gritlayout templates ID --json` for one).
2. Inspect material: `./gritlayout make` is usually enough, because without `--template` it ranks the templates for the material itself. To see the content pack summary and the ranked templates first, run the intake tool on the running engine (start it with `./gritlayout backend`, or open the app): `./gritlayout tool intake '{"paths": ["/abs/article.md", "/abs/photos"], "brief": "..."}'`. Paths must be absolute.
3. Make and export in one command:
   `./gritlayout make article.md photos/ logo.png --brief "A warm 6-page feature for Northlight. CTA: Subscribe" --template magazine-feature-spread --out out/feature.fdes --out out/feature.pdf --json`
   Options: `--brand NAME`, `--title`, `--fills '{"cta": "Book now"}'`, `--variations 3` (writes numbered files), `--no-placeholders`. `--out` takes .fdes, .pdf, .idml, .html, .epub, .png or .jpg (one image per page) and may repeat. Relative paths resolve from where the command runs.
4. Export an existing document: `./gritlayout export doc.fdes --out doc.pdf --out doc.idml`.
5. The printed report is the same as make_layout's: read `kept`, `placeholders` and `fit`, then re-run with `--fills` to finish.

## Gate

The command exits 0 and the `saved` list in its output names every requested file.

## Hands back

Paths of the written files and the report.

## Owned resources

None of its own.
