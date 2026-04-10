#!/bin/bash
# build.sh — Build Evolution X for Xiaomi 11T Pro (vili)

set -e

EVOX_DIR="${1:-$HOME/evox}"
TARGET="evolution_vili-user"

if [ ! -d "$EVOX_DIR" ]; then
  echo "[EvoX-vili] ERROR: Build directory $EVOX_DIR not found."
  exit 1
fi

cd "$EVOX_DIR"

# Enable ccache for faster rebuilds
export USE_CCACHE=1
export CCACHE_EXEC=$(which ccache)
ccache -M 50G

echo "[EvoX-vili] Setting up build environment..."
source build/envsetup.sh

echo "[EvoX-vili] Running lunch for target: $TARGET"
lunch "$TARGET"

echo "[EvoX-vili] Starting build with $(nproc --all) threads..."
mka evolution -j$(nproc --all)

echo "[EvoX-vili] Build complete!"
echo "[EvoX-vili] Output: out/target/product/vili/EvolutionX-*.zip"
