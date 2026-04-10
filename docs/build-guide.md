# Full Build Guide — Evolution X for vili

## Step 1: Install Dependencies

Run the setup script or manually install:

```bash
sudo apt update && sudo apt install -y \
  bc bison build-essential curl flex g++-multilib git gnupg gperf \
  imagemagick lib32ncurses5-dev lib32readline-dev lib32z1-dev \
  liblz4-tool libncurses5-dev libssl-dev libxml2-utils lzop \
  pngcrush rsync schedtool squashfs-tools xsltproc zip zlib1g-dev \
  python3 python3-pip openjdk-17-jdk ccache
```

Install `repo`:

```bash
mkdir ~/bin
curl https://storage.googleapis.com/git-repo-downloads/repo > ~/bin/repo
chmod a+x ~/bin/repo
echo 'export PATH=~/bin:$PATH' >> ~/.bashrc
source ~/.bashrc
```

---

## Step 2: Configure Git

```bash
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
```

---

## Step 3: Sync Evolution X Source

```bash
mkdir ~/evox && cd ~/evox
repo init -u https://github.com/Evolution-X/manifest -b vic --depth=1
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
```

> **Note:** `vic` is the Android 16 (Baklava) branch. Check [Evolution-X/manifest](https://github.com/Evolution-X/manifest) if the branch name changes.
> Full sync requires ~80–120 GB of disk space and can take several hours depending on your connection.

---

## Step 4: Clone Device Trees

From inside `~/evox`:

```bash
# Device tree (vili)
git clone https://github.com/Xiaomi-SM8350-Development/device_xiaomi_vili \
  device/xiaomi/vili

# SM8350 common device tree
git clone https://github.com/Xiaomi-SM8350-Development/device_xiaomi_sm8350-common \
  device/xiaomi/sm8350-common

# Vendor blobs
git clone https://github.com/Xiaomi-SM8350-Development/vendor_xiaomi \
  vendor/xiaomi

# Kernel source
git clone https://github.com/MiCode/Xiaomi_Kernel_OpenSource \
  -b vili-r-oss --depth=1 kernel/xiaomi/vili
```

> **Tip:** If the trees above don't have an EvoX-specific branch, check if the maintainer from the XDA thread has their own fork with EvoX patches.

---

## Step 5: Extract Vendor Blobs

See [vendor-blobs.md](vendor-blobs.md) for full instructions. Quick method using `extract-files.sh`:

```bash
cd device/xiaomi/vili
./extract-files.sh
```

Your Mi 11T Pro must be connected via ADB with USB debugging enabled.

---

## Step 6: Build

```bash
cd ~/evox
source build/envsetup.sh
lunch evolution_vili-user
mka evolution -j$(nproc --all)
```

For a faster incremental build:
```bash
export USE_CCACHE=1
export CCACHE_EXEC=$(which ccache)
ccache -M 50G
```

---

## Step 7: Output & Flashing

Output ZIP location:
```
out/target/product/vili/EvolutionX-*.zip
```

Flash via TWRP or OrangeFox:
1. Boot into recovery
2. Wipe: Dalvik, Cache, System, Data
3. Flash the EvoX ZIP
4. **Do NOT flash GApps** — included by default
5. Reboot system

---

## Build Tips

- Use `mka` instead of `make` for better parallelism
- Enable `ccache` to speed up subsequent builds drastically
- If build fails on first try, check [troubleshooting.md](troubleshooting.md)
- A full clean build can take 2–5 hours depending on CPU core count
