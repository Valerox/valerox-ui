#!/usr/bin/env bash
# Remove the valerox design from Nextcloud again (back to Nextcloud defaults).
# Usage: reset.sh [ssh-alias]   (default: pi)
set -euo pipefail

TARGET="${1:-pi}"
NC="${NC_CONTAINER:-nextcloud-aio-nextcloud}"
occ() { ssh "$TARGET" "docker exec --user www-data $NC php occ $(printf '%q ' "$@")"; }

occ config:app:delete theming_customcss customcss || true
occ app:disable theming_customcss || true
for key in name url slogan imprintUrl privacyUrl primary_color background_color logo logoheader favicon; do
  occ theming:config --reset "$key" || true
done
echo "✓ Nextcloud theming reset on $TARGET"
