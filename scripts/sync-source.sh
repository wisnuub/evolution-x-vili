#!/bin/bash
# sync-source.sh — Initialize and sync Evolution X (Android 16) source

set -e

EVOX_DIR="${1:-$HOME/evox}"
BRANCH="vic"  # Android 16 (Baklava) branch

echo "[EvoX-vili] Creating build directory: $EVOX_DIR"
mkdir -p "$EVOX_DIR" && cd "$EVOX_DIR"

echo "[EvoX-vili] Initializing repo with branch: $BRANCH"
repo init -u https://github.com/Evolution-X/manifest -b "$BRANCH" --depth=1

echo "[EvoX-vili] Syncing source (~80-120GB, this will take a while)..."
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags

echo "[EvoX-vili] Source sync complete!"
