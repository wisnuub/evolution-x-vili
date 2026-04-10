#!/bin/bash
# clone-trees.sh — Clone device, vendor, and kernel trees for vili

set -e

EVOX_DIR="${1:-$HOME/evox}"

if [ ! -d "$EVOX_DIR" ]; then
  echo "[EvoX-vili] ERROR: Build directory $EVOX_DIR not found. Run sync-source.sh first."
  exit 1
fi

cd "$EVOX_DIR"

echo "[EvoX-vili] Cloning device tree (vili)..."
git clone https://github.com/Xiaomi-SM8350-Development/device_xiaomi_vili \
  device/xiaomi/vili

echo "[EvoX-vili] Cloning SM8350 common device tree..."
git clone https://github.com/Xiaomi-SM8350-Development/device_xiaomi_sm8350-common \
  device/xiaomi/sm8350-common

echo "[EvoX-vili] Cloning vendor blobs..."
git clone https://github.com/Xiaomi-SM8350-Development/vendor_xiaomi \
  vendor/xiaomi

echo "[EvoX-vili] Cloning kernel source (vili-r-oss)..."
git clone https://github.com/MiCode/Xiaomi_Kernel_OpenSource \
  -b vili-r-oss --depth=1 kernel/xiaomi/vili

echo "[EvoX-vili] All trees cloned successfully!"
echo "[EvoX-vili] Next: cd $EVOX_DIR && bash scripts/build.sh"
