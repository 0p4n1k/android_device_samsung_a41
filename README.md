# OrangeFox Recovery Device Tree for Samsung Galaxy A41 (`SM-A415F` / `a41`)

Unofficial **OrangeFox R12.0** (`fox_12.1`) recovery device tree for the **Samsung Galaxy A41** (`SM-A415F`, MediaTek Helio P65 / `MT6768`), targeting Android 12 (One UI 4.1, base `A415FXXS8DXE2`).

- **Maintainer:** `0p4n1k`
- **Branch:** `fox_12.1`

---

## Device Specifications

| Component | Details |
| :--- | :--- |
| **Model** | `SM-A415F` (`a41`, `a41eea`, `a41xx`) |
| **SoC** | MediaTek Helio P65 (`MT6768`, `k68v1_64_titan`) |
| **CPU** | Octa-core (`2× Cortex-A75` + `6× Cortex-A55`) |
| **GPU** | ARM Mali-G52 MC2 |
| **Display** | 6.1" Super AMOLED, `1080 × 2400` (20:9), Infinity-U waterdrop notch |
| **Stock Firmware Base** | Android 12 (`SP1A.210812.016` / `A415FXXS8DXE2`) |
| **Partition Layout** | Dynamic Partitions (`super`), `32 MiB` `recovery` partition |
| **Header / Compression** | Boot Header v2 (`pagesize=2048`), GZIP ramdisk |

---

## Status

### Working
- [x] Booting OrangeFox R12.0 (`fox_12.1`) on Android 12 bootloader
- [x] Display, touchscreen, brightness control (`/sys/class/backlight/panel/brightness`)
- [x] Notch & status bar alignment (`1080×2400`, `OF_STATUS_H=84`)
- [x] Dynamic partitions (`system`, `vendor`, `product`, `odm` via `/dev/block/mapper/*`)
- [x] ADB & MTP USB ConfigFS (`04E8:6860`)
- [x] Backup / restore & flashable `.zip` / Odin `.tar` generation

### Known Issues / TODO
- [ ] `/data` FBE decryption (`fileencryption=aes-256-xts:aes-256-cts:v1` with Trustonic TEE 1.1 / `keymaster@4.0` / `gatekeeper@1.0`) — planned for a future update. Format Data works for unencrypted setups.

---

## Build Instructions

1. Sync OrangeFox **`fox_12.1`** sources using the [OrangeFox sync script](https://gitlab.com/OrangeFox/sync):
   ```bash
   git clone https://gitlab.com/OrangeFox/sync.git ~/OrangeFox_sync
   cd ~/OrangeFox_sync
   ./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1
   ```
2. Clone this device tree into `device/samsung/a41`:
   ```bash
   git clone -b fox_12.1 https://github.com/0p4n1k/android_device_samsung_a41.git ~/fox_12.1/device/samsung/a41
   ```
3. Build:
   ```bash
   cd ~/fox_12.1
   unset USE_CCACHE CCACHE_EXEC
   export ALLOW_MISSING_DEPENDENCIES=true
   source build/envsetup.sh
   lunch twrp_a41-eng
   mka adbd recoveryimage
   ```

> **Note on `32 MiB` partition size:** The stock/prebuilt `4.14.186` kernel supports `CONFIG_RD_GZIP=y` only. `BOARD_RECOVERY_IMAGE_PREPARE` trims unused languages (retaining `en` + `fr_FR`), symlinks secondary fonts to Roboto, and drops `fastbootd` so the GZIP ramdisk fits cleanly inside the `32 MiB` `recovery` partition.

---

## Flashing Instructions (Odin3 / `samloader-rs`)

### Prerequisites
1. Unlock the bootloader (`Developer Options → OEM Unlocking` → Download Mode long-press `Volume Up`), then boot Android once with Wi-Fi enabled so **VaultKeeper** keeps `OEM LOCK: OFF (U)`.
2. Prepare a Magisk-style patched **`vbmeta.img`** from your stock `A415FXXS8DXE2` firmware:
   - Patch the 32-bit AVB flags integer at byte offset `0x78` (`0x7B = 0x03`, `VERIFICATION_DISABLED | HASHTREE_DISABLED`) while keeping Samsung's header and leaving `vbmeta_samsung.img` **100% stock** (an unsigned or testkey-signed `vbmeta` triggers `OK_NOT_SIGNED` or `public_key rejected (5)` on `SM-A415F`).

### Flashing
1. Boot into **Download Mode** (`Volume Up + Volume Down` with USB plugged in).
2. Flash `OrangeFox-R12.0-Unofficial-a41.img.tar` (and the patched `vbmeta.img` on first install) in Odin **AP** with **Auto-Reboot unchecked** (or `samloader flash --no-reboot`).
3. **Immediately** reboot straight to recovery so stock Android does not overwrite `recovery`:
   - Keep the USB cable connected.
   - Hold **`Volume Down + Power`** (~7s) until the screen turns black, then immediately switch to **`Volume Up + Power`** until OrangeFox appears.
4. *(First install after changing `vbmeta`)*: Format Data if `/data` fails to mount.

---

## Credits
- **OrangeFox Recovery Project** for the `fox_12.1` recovery sources and build system
- **TeamWin** ([TeamWin/android_device_samsung_a41](https://github.com/TeamWin/android_device_samsung_a41)) for the base `a41` recovery tree
- **Galaxy-MT6768** (`DevZillion`, `EdwinT2`) for `MT6768` bring-up references
- **physwizz** ([physwizz/A415f-S](https://github.com/physwizz/A415f-S)) for the `4.14.186-physwizz+` Android 12 kernel
