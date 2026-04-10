# Extracting Vendor Blobs — Mi 11T Pro (vili)

Vendor blobs are proprietary binaries from Xiaomi that are required for hardware to function (camera, sensors, audio, etc.). You must extract them directly from your device or a stock ROM dump.

---

## Method 1: Extract from Device (Recommended)

### Requirements
- Mi 11T Pro running stock MIUI/HyperOS
- USB debugging enabled
- `adb` installed and device connected

### Steps

```bash
# Verify device is connected
adb devices

# Navigate to device tree
cd ~/evox/device/xiaomi/vili

# Run the extraction script
./extract-files.sh
```

This will pull all required blobs from your device and place them into `vendor/xiaomi/vili/`.

---

## Method 2: Extract from Stock ROM Dump

If you don't want to use your device directly:

1. Download the latest MIUI/HyperOS fastboot ROM for vili from [Xiaomi Firmware Updater](https://xiaomifirmwareupdater.com/archive/miui/vili/)
2. Extract the `system`, `vendor`, `product`, and `odm` partitions
3. Use `extract-files.sh` with the path to the extracted dump:

```bash
./extract-files.sh /path/to/dump
```

---

## Method 3: Use a Pre-extracted Vendor Repo

If a pre-extracted vendor repo is available from the community (e.g. TheMuppets):

```bash
git clone https://github.com/TheMuppets/proprietary_vendor_xiaomi \
  vendor/xiaomi
```

> Check if the `vili` device is included in the repo before using this method.

---

## Notes

- Never commit vendor blobs to a public repository — they are proprietary
- Add `vendor/` to your `.gitignore` in the build root
- Re-extract blobs if you update your stock firmware version
