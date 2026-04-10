# Evolution X (Android 16) — Xiaomi 11T Pro (vili)

This repository contains the build guide, setup scripts, and resources for building **Evolution X** (Android 16) from source for the **Xiaomi 11T Pro** (codename: `vili`, Snapdragon 888).

---

## Device Info

| Property | Value |
|---|---|
| Device | Xiaomi 11T Pro |
| Codename | `vili` |
| SoC | Snapdragon 888 (SM8350) |
| Architecture | `arm64` |
| Android Target | 16 (Baklava) |
| ROM | Evolution X |

---

## Prerequisites

- Linux machine (Ubuntu 22.04+ recommended)
- Minimum 16GB RAM, 300GB free disk space
- Unlocked bootloader + custom recovery (TWRP / OrangeFox)
- `git`, `repo`, `adb`, `fastboot` installed

---

## Quick Start

```bash
# 1. Set up the environment
bash scripts/setup-env.sh

# 2. Sync sources
bash scripts/sync-source.sh

# 3. Clone device trees
bash scripts/clone-trees.sh

# 4. Build
bash scripts/build.sh
```

Or follow the [full step-by-step guide](docs/build-guide.md).

---

## Repository Structure

```
evolution-x-vili/
├── docs/
│   ├── build-guide.md        # Full build guide
│   ├── vendor-blobs.md       # How to extract vendor blobs
│   └── troubleshooting.md    # Common errors & fixes
├── scripts/
│   ├── setup-env.sh          # Install build dependencies
│   ├── sync-source.sh        # Sync Evolution X source
│   ├── clone-trees.sh        # Clone device/vendor/kernel trees
│   └── build.sh              # Build the ROM
└── README.md
```

---

## Resources

- [Evolution X Official](https://evolution-x.org)
- [Evolution X Manifest](https://github.com/Evolution-X/manifest)
- [Xiaomi Kernel OpenSource (vili)](https://github.com/MiCode/Xiaomi_Kernel_OpenSource/tree/vili-r-oss)
- [XDA Thread — EvoX vili](https://xdaforums.com/t/rom-oss-16-0-evolution-x-for-xiaomi-11t-pro-vili.4780058/)

---

## License

MIT — see [LICENSE](LICENSE)
