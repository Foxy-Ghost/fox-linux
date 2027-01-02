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

# Desktop (M3): skel do Openbox/tint2/GTK + wallpaper
if [ -d "$ROOT_DIR/desktop/skel" ]; then
  mkdir -p "$CONFIG/includes.chroot/etc/skel/.config"
  cp -v "$ROOT_DIR"/desktop/skel/.xinitrc "$CONFIG/includes.chroot/etc/skel/.xinitrc"
  cp -rv "$ROOT_DIR"/desktop/skel/.config/. "$CONFIG/includes.chroot/etc/skel/.config/"
fi
if [ -f "$ROOT_DIR/desktop/wallpaper/fox-wallpaper.png" ]; then
  mkdir -p "$CONFIG/includes.chroot/usr/share/backgrounds/fox"
  cp -v "$ROOT_DIR"/desktop/wallpaper/fox-wallpaper.png "$CONFIG/includes.chroot/usr/share/backgrounds/fox/"
fi

# Instalador Fox USB (M4) e serviço de persistência
if [ -f "$ROOT_DIR/installer/fox-installer" ]; then
  mkdir -p "$CONFIG/includes.chroot/usr/local/bin" "$CONFIG/includes.chroot/usr/local/sbin"
  cp -v "$ROOT_DIR"/installer/fox-installer "$CONFIG/includes.chroot/usr/local/bin/fox-installer"
  cp -v "$ROOT_DIR"/installer/persistence/fox-persistence-check.sh "$CONFIG/includes.chroot/usr/local/sbin/fox-persistence-check"
  mkdir -p "$CONFIG/includes.chroot/etc/systemd/system"
  cp -v "$ROOT_DIR"/installer/persistence/fox-persistence.service "$CONFIG/includes.chroot/etc/systemd/system/"
  mkdir -p "$CONFIG/includes.chroot/etc/systemd/system/multi-user.target.wants"
  ln -sfn ../fox-persistence.service \
    "$CONFIG/includes.chroot/etc/systemd/system/multi-user.target.wants/fox-persistence.service"
fi

# Bootloaders: overrides de config (auto-boot timeout, etc.)
if [ -d "$ROOT_DIR/build/bootloaders" ]; then
  mkdir -p "$CONFIG/bootloaders"
  cp -rv "$ROOT_DIR"/build/bootloaders/. "$CONFIG/bootloaders/"
fi

echo "== config/ sincronizado =="
find "$CONFIG" -maxdepth 4 -type f | sort
