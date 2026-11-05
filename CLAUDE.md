# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

User documentation for Sveriges dataportal (DIGG), published at https://docs.dataportal.se/. It is a MkDocs site; the content is written in **Swedish**. Keep new and edited text in Swedish, consistent with the surrounding pages.

## Commands

Both scripts run MkDocs inside the `metasolutions/mkdocs` Docker image (`linux/amd64`), so Docker is required; there is no local Python/MkDocs setup.

- `./serve.sh` — live-reloading dev server at http://localhost:8000
- `./build.sh <deploy-dir>` — build the static site into `<deploy-dir>` (required argument; mounted as `site/` in the container). The README's claim that it builds "all languages" into `site` is outdated.

There are no tests or linters. Verifying a change means running `./serve.sh` and checking the rendered page (MkDocs also warns about broken internal links during build/serve).

On macOS the scripts need `greadlink` from coreutils.

## Structure

- `mkdocs.yml` — site config and the **`nav` tree**. A new page is only reachable from the menu once added to `nav`. Some nav entries are absolute URLs to the separately-served metadata specifications (`/dcat/sv`, `/prof/sv`, etc.).
- `docs/` — Markdown content, one directory per product area: `catalog/` (Delad katalog), `concepts/` (Begrepp/Editera), `specifications/`, `registry/` (admin.dataportal.se / Registrera), `accessibility/`, plus top-level `index.md`, `accounts.md`, `faq.md`. Screenshots live in an `img/` folder next to the pages that use them and are referenced relatively (`![Alt text](img/foo.png)`); alt text is written as a Swedish description of the screenshot.
- `material/` — a vendored, customized copy of the mkdocs-material theme (used via `theme.name: null` + `custom_dir`). Change look/layout here, not via a pip-installed theme.
- Enabled Markdown extensions: `admonition`, `attr_list`, `toc` (with permalinks).

### `docs/dcat/` is a separate repository

`docs/dcat/` is gitignored in this repo. It is a checkout/copy of the DCAT-AP-SE specification repo (`github.com/DIGGSweden/DCAT-AP-SE`), whose `docs/*.md` pages (harvesting, quality, examples, geodata, …) are wired into this site's "Metadata" nav section. Edits to those pages belong in the DCAT-AP-SE repo, not here. `docs/syncDCAT.sh` (run from `docs/`) replaces `docs/dcat` with a copy of a sibling checkout at `../../../specs/dcat-ap-se`.
