#!/bin/bash
# setup-env.sh — Install all build dependencies for Evolution X (vili)

set -e

echo "[EvoX-vili] Installing build dependencies..."

sudo apt update && sudo apt install -y \
  bc bison build-essential curl flex g++-multilib git gnupg gperf \
  imagemagick lib32ncurses5-dev lib32readline-dev lib32z1-dev \
  liblz4-tool libncurses5-dev libssl-dev libxml2-utils lzop \
  pngcrush rsync schedtool squashfs-tools xsltproc zip zlib1g-dev \
  python3 python3-pip openjdk-17-jdk ccache

echo "[EvoX-vili] Installing repo tool..."
mkdir -p ~/bin
curl https://storage.googleapis.com/git-repo-downloads/repo > ~/bin/repo
chmod a+x ~/bin/repo

if ! grep -q 'PATH=~/bin' ~/.bashrc; then
  echo 'export PATH=~/bin:$PATH' >> ~/.bashrc
fi

echo "[EvoX-vili] Setup complete! Run: source ~/.bashrc"
