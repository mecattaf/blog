# Authoring mecattaf.dev

This site is stock [mmdoc](https://github.com/ryantm/mmdoc) with the existing
palette and favicon plus narrowly scoped presentation fixes in
`static/site.css`. Do not add custom layout, components, JavaScript,
typography, or navigation. Improvements to those concerns belong upstream in
mmdoc.

## Add a page

1. Create a Markdown file under `content/`.
2. Give its first heading a unique explicit anchor:

   ```markdown
   # Page title {#page-anchor}
   ```

3. Add `* [](#page-anchor)` to `content/toc.md` in the intended order.
4. Run `./scripts/check.sh`.

The first reference in `toc.md` becomes `dist/index.html`. Each later file is
written to `dist/<markdown-filename>/index.html`.

## Standalone pages

A page that must not sit in the site's navigation goes in
`static/pages/<name>/` as a prebuilt, self-contained `index.html`. It is served
at `/<name>/`, links to nothing else on the site, and is not in `toc.md`, the
search index or `llms.txt`. Put the Markdown source beside it as `<name>.md`;
the build also serves it as `/<name>.txt`.

## mmdoc Markdown

mmdoc supports CommonMark plus cross-references, GitHub tables, Pandoc-style
admonitions, and definition lists. Local SVG, JPEG, JPG, WebP, PNG, GIF, and BMP
files under `content/` are copied to both generated outputs. Article images live
in the repository under `content/images/<article>/`; the old
`https://assets.mecattaf.dev/` R2 host was retired on 2026-12-08.

## Build and dependency updates

- `./scripts/build.sh` generates `dist/` with `vendor/mmdoc`.
- `./scripts/check.sh` builds and verifies the expected pages and overrides.
- `nix run .#mmdoc -- mecattaf.dev content out` runs the revision pinned in
  `flake.lock` directly.
- `.github/workflows/update-mmdoc.yml` updates the pin and static binary daily,
  tests them together, and commits only a passing update.

Do not edit generated `dist/` files or the `vendor/mmdoc` binary by hand.
