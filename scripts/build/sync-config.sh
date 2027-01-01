#!/usr/bin/env bash
# Fox Linux - sync sources (build/, fox-terminal/) into live-build config/
# Single source of truth: build/hooks, build/package-lists, fox-terminal/.
# This script is the ONLY place that populates build/live-build/config/.
set -eu

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG="$ROOT_DIR/build/live-build/config"

mkdir -p \
  "$CONFIG/hooks/normal" \
  "$CONFIG/package-lists" \
  "$CONFIG/includes.chroot/opt/fox/fox-terminal/configuration" \
  "$CONFIG/includes.chroot/opt/fox/fox-terminal/commands"

cp -v "$ROOT_DIR"/build/hooks/normal/*.hook.chroot "$CONFIG/hooks/normal/"
chmod +x "$CONFIG"/hooks/normal/*.hook.chroot

cp -v "$ROOT_DIR"/build/package-lists/*.list.chroot "$CONFIG/package-lists/"

cp -v "$ROOT_DIR"/fox-terminal/configuration/* "$CONFIG/includes.chroot/opt/fox/fox-terminal/configuration/"
cp -v "$ROOT_DIR"/fox-terminal/commands/fox "$CONFIG/includes.chroot/opt/fox/fox-terminal/commands/"

# fox-firstboot: senha de root no primeiro uso (M2)
mkdir -p "$CONFIG/includes.chroot/etc/profile.d"
cp -v "$ROOT_DIR"/fox-terminal/firstboot/fox-firstboot.sh "$CONFIG/includes.chroot/etc/profile.d/fox-firstboot.sh"

# Bootloaders: overrides de config (auto-boot timeout, etc.)
if [ -d "$ROOT_DIR/build/bootloaders" ]; then
  mkdir -p "$CONFIG/bootloaders"
  cp -rv "$ROOT_DIR"/build/bootloaders/. "$CONFIG/bootloaders/"
fi

echo "== config/ sincronizado =="
find "$CONFIG" -maxdepth 4 -type f | sort
