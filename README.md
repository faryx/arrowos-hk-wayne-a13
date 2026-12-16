# ArrowOS-HK 13.1 (Android 13) for Xiaomi Mi 6X (`wayne`)

Custom ROM build manifest, helper scripts, and verified ROM-tree patches for **Xiaomi Mi 6X (`wayne` / SDM660)** based on **[ArrowOS-HK (`arrow-13.1_ext`)](https://github.com/ArrowOS-HK/android_manifest)**.

## Build Info
- **ROM:** `Arrow-v13.1_ext-wayne-20261216-vanilla`
- **Build Type:** `user` / SELinux **Enforcing** / Private Release Keys
- **Partition Layout:** Non-Dynamic EXT4 (`system` 3.000 GiB stock-compatible / `vendor` 2.000 GiB, no `/metadata` mount)
- **Built-in Kernel:** Linux `4.19.325-cip136-st20-perf` (BakaSU + SUSFS v2.4.0 + BORE + 300Hz, prebuilt `Image.gz-dtb`)
- **Maintainer:** `faryx` ([@labubuwashere](https://t.me/labubuwashere))
- **Audio:** Lunaris Dolby (`TARGET_USE_DOLBY := true`)
- **Changelog:** [Telegraph](https://telegra.ph/wayne-ArrowOS-Ext-131-HK-12-16-2)

## Repositories
- Device tree: [`faryx/android_device_xiaomi_wayne`](https://github.com/faryx/android_device_xiaomi_wayne) (`arrow-13.1`)
- Vendor blobs: [`faryx/android_vendor_xiaomi_wayne`](https://github.com/faryx/android_vendor_xiaomi_wayne) (`arrow-13.1`)
- Kernel source (`4.19.264` inline reference): [`faryx/android_kernel_xiaomi_wayne`](https://github.com/faryx/android_kernel_xiaomi_wayne) (`arrow-13.1`)

## Key Changes & Fixes
- Non-Dynamic EXT4 `fstab.qcom` & `BoardConfig.mk` with stock 3 GiB `system` size and `/metadata` removed (fixes `E1001` & `enablefilecrypto_failed` on stock partition layouts).
- Built-in verified `4.19.325` kernel (`BakaSU` + `SUSFS v2.4.0` + `BORE` + `300Hz`).
- CAF/MIUI-aligned LTE RSRP & WCDMA RSCP signal bar thresholds in `CarrierConfig` (`vendor.xml`).
- Lunaris Dolby (`TARGET_USE_DOLBY := true`) + fixed app icon, USB OTG, EIS, Camera2 HAL fixes, and updated About Phone MI 6X banner.
- Per-app **Hide Developer Status & USB Debugging** (`Settings -> Sharpener -> Misc -> Hide developer status`) consistent across:
  - `SettingsProvider` (Global table spoofed to `0`, Secure table clean when absent)
  - `USB_STATE` broadcasts (`ContextImpl` / `LoadedApk`)
  - `Zygote` + `bionic` (`__system_property_get` / `_read` / `_read_callback` + `connect()` blocking `@jdwp-control` & `/dev/socket/adbd`)
  - `ActivityManagerService` Binder IPC + `/system/bin/getprop` (subprocess `getprop` / `popen` returns identical sanitized values)
- Consistent `Build.FINGERPRINT` (`BUILD_NUMBER` aligned across all partitions), non-`unknown` `ro.bootloader` fallback, private release signing keys support, and `/system/addon.d` omitted from system image.

## Build Flow
```bash
mkdir -p ~/arrow13_ext && cd ~/arrow13_ext
repo init -u https://github.com/ArrowOS-HK/android_manifest -b arrow-13.1_ext --git-lfs
mkdir -p .repo/local_manifests
cp /path/to/arrowos-hk-wayne-a13/local_manifests/wayne.xml .repo/local_manifests/
repo sync -c --no-clone-bundle --no-tags -j"$(nproc)"

# 1. Apply all 7 verified ROM patches
ROM_DIR=~/arrow13_ext /path/to/arrowos-hk-wayne-a13/scripts/apply_patches.sh

# 2. (Optional, recommended) Generate private release signing keys locally
ROM_DIR=~/arrow13_ext /path/to/arrowos-hk-wayne-a13/scripts/generate_keys.sh

# 3. Build ROM (sets BUILD_NUMBER automatically for fingerprint consistency)
ROM_DIR=~/arrow13_ext /path/to/arrowos-hk-wayne-a13/scripts/build.sh
```

## Optional Post-Boot SUSFS Setup (with BakaSU)
```bash
su -c "/data/adb/ksu/bin/ksu_susfs config sus_path add /data/adb; \
/data/adb/ksu/bin/ksu_susfs config sus_path add /system/addon.d; \
/data/adb/ksu/bin/ksu_susfs config hide_sus_mnts_for_non_su_procs add; \
/data/adb/ksu/bin/ksu_susfs config avc_log_spoofing add"
```
