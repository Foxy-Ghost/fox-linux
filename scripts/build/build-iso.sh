#!/usr/bin/env bash
# Build Fox Linux ISO (must run inside isolated Debian environment)
set -eu

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BUILD_DIR="$ROOT_DIR/build/live-build"
OUT_DIR="$ROOT_DIR/output"

echo "== Fox Linux build =="
echo "Root: $ROOT_DIR"

# Safety: refuse obvious non-isolated host hint
if [ -r /etc/linuxmint/info ]; then
  echo "ERRO: ambiente Linux Mint detectado. Não execute o build aqui." >&2
  echo "Use um contêiner Debian/CI isolado." >&2
  exit 2
fi

if ! command -v lb >/dev/null 2>&1; then
  echo "ERRO: live-build (lb) não encontrado. Instale dependências no ambiente Debian isolado." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
cd "$BUILD_DIR"

lb clean --purge || true
bash auto/config

# Sync into config/ paths that live-build actually reads
mkdir -p config/hooks/normal config/package-lists config/includes.chroot
cp -v "$ROOT_DIR"/build/hooks/normal/*.hook.chroot config/hooks/normal/
chmod +x config/hooks/normal/*.hook.chroot
cp -v "$ROOT_DIR"/build/package-lists/*.list.chroot config/package-lists/
if [ -d "$ROOT_DIR/build/includes.chroot" ]; then
  cp -rv "$ROOT_DIR/build/includes.chroot/." config/includes.chroot/
fi
mkdir -p config/includes.chroot/opt/fox/fox-terminal/configuration config/includes.chroot/opt/fox/fox-terminal/commands
cp -v "$ROOT_DIR"/fox-terminal/configuration/* config/includes.chroot/opt/fox/fox-terminal/configuration/
cp -v "$ROOT_DIR"/fox-terminal/commands/fox config/includes.chroot/opt/fox/fox-terminal/commands/

echo "== config tree =="
find config -maxdepth 4 -type f | sort

lb build 2>&1 | tee "$OUT_DIR/build.log"

ISO_COUNT=$(ls "$BUILD_DIR"/*.iso 2>/dev/null | wc -l)
if [ "$ISO_COUNT" -eq 0 ]; then
  echo "ERRO: nenhuma ISO gerada." >&2
  exit 1
fi

mv -v "$BUILD_DIR"/*.iso "$OUT_DIR"/
cd "$OUT_DIR"
sha256sum *.iso > SHA256SUMS
ls -lh *.iso SHA256SUMS
echo "Build concluído."
