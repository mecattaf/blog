#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
dist_dir="$repo_root/dist"
mmdoc_bin=${MMDOC_BIN:-"$repo_root/vendor/mmdoc"}

if [[ ! -x "$mmdoc_bin" ]]; then
  printf 'mmdoc binary is missing or not executable: %s\n' "$mmdoc_bin" >&2
  exit 1
fi

build_root=$(mktemp -d "${TMPDIR:-/tmp}/mecattaf-dev-build.XXXXXX")
trap 'rm -rf -- "$build_root"' EXIT

"$mmdoc_bin" mecattaf.dev "$repo_root/content" "$build_root"

# dist/ is generated output and is always replaced as a unit.
rm -rf -- "$dist_dir"
cp -R "$build_root/multi" "$dist_dir"
cp "$repo_root/static/palette.css" "$dist_dir/palette.css"
cp "$repo_root/static/site.css" "$dist_dir/site.css"
cp "$repo_root/static/_redirects" "$dist_dir/_redirects"

# Plain-text copies of each page, for pasting into or fetching by LLMs.
for md in "$repo_root"/content/*.md; do
  name=$(basename "$md" .md)
  case "$name" in toc|_template|hello-world|enoki-postmortem) continue ;; esac
  cp "$md" "$dist_dir/$name.txt"
done

while IFS= read -r -d '' page; do
  sed -i "/mmdoc[^']*\\.css/a\\    <link rel='stylesheet' href='palette.css'>" "$page"
  sed -i "/palette\\.css/a\\    <link rel='stylesheet' href='site.css'>" "$page"
done < <(find "$dist_dir" -type f -name index.html -print0)

# Prebuilt one-off React page (source in apps/providers, built output committed
# in static/providers because Pages runs only this script). Copied after the
# CSS injection loop so the self-contained page is left untouched.
cp -R "$repo_root/static/providers" "$dist_dir/providers"

# Standalone pages: served at /<name>/ with no site navigation and listed
# nowhere. Each directory under static/pages holds a prebuilt index.html. A
# <name>.md beside it is also served as /<name>.txt.
if [[ -d "$repo_root/static/pages" ]]; then
  for page in "$repo_root"/static/pages/*/; do
    name=$(basename "$page")
    rm -rf -- "${dist_dir:?}/$name"
    cp -R "$page" "$dist_dir/$name"
    if [[ -f "$page/$name.md" ]]; then
      cp "$page/$name.md" "$dist_dir/$name.txt"
    fi
  done
fi

printf 'mmdoc site -> %s\n' "$dist_dir"
