#!/usr/bin/env bash
# Apply the valerox design to a Nextcloud AIO instance on a deploy target.
# Usage: apply.sh [ssh-alias]   (default: pi)
# Everything goes through occ – no files are copied onto the host.
set -euo pipefail
cd "$(dirname "$0")"

TARGET="${1:-pi}"
NC="${NC_CONTAINER:-nextcloud-aio-nextcloud}"
NC_NAME="${NC_NAME:-Cloud}"
NC_URL="${NC_URL:-https://valerox-dev.de}"
NC_SLOGAN="${NC_SLOGAN:-Selbst gehostet, ohne Cloud-Plattform dazwischen.}"
NC_IMPRINT="${NC_IMPRINT:-https://valerox-dev.de/impressum}"
NC_PRIVACY="${NC_PRIVACY:-https://valerox-dev.de/datenschutz}"

TOKENS=../../app/assets/css/tokens.css
token() { grep -m1 -- "--$1:" "$TOKENS" | sed -E 's/.*: *(#[0-9a-fA-F]+);.*/\1/'; }
BG="$(token bg)"          # first match = dark theme
ACCENT="$(token accent)"

# occ on the target; arguments are quoted for the remote shell
occ() { ssh "$TARGET" "docker exec --user www-data $NC php occ $(printf '%q ' "$@")"; }
# copy a local file into the container's /tmp via stdin
put() { ssh "$TARGET" "docker exec -i --user www-data $NC sh -c 'cat > $2'" < "$1"; }

echo "→ build CSS"
node build.mjs

echo "→ Custom CSS app"
if occ app:list | grep -q 'theming_customcss'; then
  occ app:enable theming_customcss
else
  occ app:install theming_customcss
fi

echo "→ theming: name, links, colours"
occ theming:config name "$NC_NAME"
occ theming:config url "$NC_URL"
occ theming:config slogan "$NC_SLOGAN"
occ theming:config imprintUrl "$NC_IMPRINT"
occ theming:config privacyUrl "$NC_PRIVACY"
occ theming:config primary_color "$ACCENT"
occ theming:config background_color "$BG"

echo "→ theming: logo, header logo, favicon"
put assets/logo.svg /tmp/vx-logo.svg
put assets/favicon.svg /tmp/vx-favicon.svg
occ theming:config logo /tmp/vx-logo.svg
occ theming:config logoheader /tmp/vx-logo.svg
occ theming:config favicon /tmp/vx-favicon.svg
ssh "$TARGET" "docker exec $NC rm -f /tmp/vx-logo.svg /tmp/vx-favicon.svg"

echo "→ custom CSS"
put dist/custom.css /tmp/vx-custom.css
ssh "$TARGET" "docker exec --user www-data $NC sh -c 'php occ config:app:set theming_customcss customcss --value \"\$(cat /tmp/vx-custom.css)\" >/dev/null && rm -f /tmp/vx-custom.css'"
# new URL for the stylesheet, so browsers drop their cached copy
occ config:app:set theming_customcss cachebuster --value "$(date +%s)" >/dev/null

echo "✓ valerox design applied to $NC on $TARGET"
