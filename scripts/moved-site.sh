#!/bin/sh
# Builds the site GitHub Pages serves since SKILLd20 moved to https://skilld20.app
# (v3, Phase 7): one small page per old address that sends the visitor to the
# matching page there, plus a 404 page that sends anything else to the front
# page. Nothing else from this repository is published any more; the old
# read-only copy stays in the repository as an archive.
#
#   sh scripts/moved-site.sh <output folder>
#
# The deploy workflow (.github/workflows/deploy-pages.yml) runs this.

set -eu

out="${1:?usage: sh scripts/moved-site.sh <output folder>}"
mkdir -p "$out"

# Old page, then where it lives now.
pages='index.html /
foundations.html /encyclopedia/foundations
materials.html /encyclopedia/materials
feats.html /encyclopedia/feats
skills.html /encyclopedia/skills
rituals.html /
rules.html /
crafting.html /
404.html /'

echo "$pages" | while read -r page path; do
  url="https://skilld20.app$path"
  cat > "$out/$page" <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SKILLd20 has moved</title>
  <meta http-equiv="refresh" content="0; url=$url">
  <link rel="canonical" href="$url">
  <meta name="robots" content="noindex">
  <style>
    body { margin: 0; min-height: 100vh; display: grid; place-items: center; background: #020812; color: #e8e2d4; font: 18px/1.5 Lato, system-ui, sans-serif; }
    main { padding: 24px; text-align: center; }
    a { color: #5fd0d8; }
  </style>
</head>
<body>
  <main>
    <h1>SKILLd20 has moved</h1>
    <p>It now lives at <a href="$url">skilld20.app</a>.</p>
  </main>
  <script>location.replace('$url');</script>
</body>
</html>
EOF
done

echo "Built $(ls "$out" | wc -l) pages in $out"
