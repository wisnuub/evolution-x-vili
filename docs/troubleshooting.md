# Troubleshooting Common Build Errors

## 1. `repo sync` Fails

**Error:** `error: Cannot fetch ... SSL error`

**Fix:**
```bash
git config --global http.sslVerify false
repo sync -c -j4 --force-sync  # reduce -j if network unstable
```

---

## 2. Out of Memory During Build

**Error:** `virtual memory exhausted` or `killed`

**Fix:**
```bash
# Add swap space
sudo fallocate -l 16G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
```

Reduce parallel jobs:
```bash
mka evolution -j8  # instead of $(nproc --all)
```

---

## 3. Missing Vendor Blobs

**Error:** `No rule to make target 'vendor/xiaomi/vili/...'`

**Fix:** You haven't extracted vendor blobs yet. See [vendor-blobs.md](vendor-blobs.md).

---

## 4. Kernel Build Fails

**Error:** `clang: error: no such file or directory`

**Fix:** Make sure Clang toolchain path is correct in your `BoardConfig.mk`:
```makefile
TARGET_KERNEL_CLANG_VERSION := r450784e  # or latest available
```

---

## 5. `lunch` Target Not Found

**Error:** `evolution_vili` not found after `lunch`

**Fix:** Device tree not cloned into the correct path. Verify:
```bash
ls device/xiaomi/vili/AndroidProducts.mk
```
If missing, re-clone the device tree.

---

## 6. Dirty Build Errors After Changes

Do a full clean build:
```bash
make installclean
# or full wipe:
rm -rf out/
```

---

## 7. Play Integrity / SafetyNet Issues

Evolution X includes built-in Play Integrity spoofing. If it still fails:
- Flash the latest **PlayIntegrityFix** Magisk module
- Clear Google Play Store data and cache, then reboot

---

## Resources

- [XDA Thread — EvoX vili](https://xdaforums.com/t/rom-oss-16-0-evolution-x-for-xiaomi-11t-pro-vili.4780058/)
- [Evolution X Telegram](https://t.me/EvolutionXOfficial)
- [Android Build FAQ — XDA](https://xdaforums.com/t/guide-how-to-compile-android-from-source.2523745/)
