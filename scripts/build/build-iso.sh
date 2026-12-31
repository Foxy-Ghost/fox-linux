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

# Sync sources into config/ (single sync implementation, shared with CI)
bash "$ROOT_DIR/scripts/build/sync-config.sh"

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
