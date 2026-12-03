#!/usr/bin/env bash
# Copy design/tokens.css (the design export) to app/assets/css/tokens.css.
# Component CSS is ported by hand: components.css deviates from the source
# (hover rules gated behind (hover:hover) and (pointer:fine)).
set -euo pipefail
cd "$(dirname "$0")/.."

src=design/tokens.css
dst=app/assets/css/tokens.css
{
  echo '/* Design tokens – generated copy of design/tokens.css (make sync-tokens). Do not edit by hand. */'
  cat "$src"
} > "$dst"
echo "synced $src -> $dst"
