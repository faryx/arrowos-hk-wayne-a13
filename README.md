# ArrowOS-HK 13.1 (Android 13) for Xiaomi Mi 6X (`wayne`)

Custom ROM build source, local manifest, and ROM-tree patches for **Xiaomi Mi 6X (`wayne` / SDM660)** based on **[ArrowOS-HK (`arrow-13.1_ext`)](https://github.com/ArrowOS-HK/android_manifest)**.

## Build Info
- **ROM:** `Arrow-v13.1_ext-wayne-20261216-vanilla`
- **Build Type:** `user` / SELinux **Enforcing**
- **Partition Layout:** Non-Dynamic EXT4 (`system` 3.000 GiB stock-compatible / `vendor` 2.000 GiB)
- **Built-in Kernel:** Linux `4.19.325-cip136-st20-perf` (BakaSU + SUSFS v2.4.0 + BORE 5.1.0 + HZ300, prebuilt `Image.gz-dtb`)
- **Maintainer:** `faryx`
- **Audio:** Lunaris Dolby (`TARGET_USE_DOLBY := true`)

## Repositories
- Device tree: [`faryx/android_device_xiaomi_wayne`](https://github.com/faryx/android_device_xiaomi_wayne) (`arrow-13.1`)
- Vendor blobs: [`faryx/android_vendor_xiaomi_wayne`](https://github.com/faryx/android_vendor_xiaomi_wayne) (`arrow-13.1`)
- Kernel source (inline `4.19.264`): [`faryx/android_kernel_xiaomi_wayne`](https://github.com/faryx/android_kernel_xiaomi_wayne) (`arrow-13.1`)

## Key Fixes Included
- Non-Dynamic EXT4 `fstab.qcom` & `BoardConfig.mk` + `user` / SELinux Enforcing sepolicy fixes (`init.qcom.power.rc`, `init.qcom.wifi.sh`, `qti_init_shell.te`).
- Fixed Camera2 HAL `SIGSEGV` (`libqti-perfd-client/client.c` NULL check) & updated MIUI/wayne camera blobs in `vendor/xiaomi/wayne`.
- Enabled `TARGET_USE_DOLBY := true` (Lunaris Dolby) and USB OTG / audio effects configuration.
- Custom About Phone MI 6X hardware banner & device image (`hk_about.xml`, `drawable-nodpi`).
- CAF/MIUI-aligned LTE RSRP & WCDMA RSCP signal bar thresholds in `CarrierConfig` (`vendor.xml`: `lte_rsrp_thresholds_int_array = [-133, -125, -118, -110]`, `use_only_rsrp_for_lte_signal_bar_bool = true`).
- Removed `rawdump` `/metadata` dependency from `BoardConfig.mk` & `fstab.qcom` so devices with stock `vfat` `mmcblk0p57` boot cleanly without `enablefilecrypto_failed`.
- Built-in per-app **Hide developer status & ADB debugging** (`Settings -> Sharpener -> Misc -> Hide developer status`) across `SettingsProvider`, `USB_STATE` broadcasts, and `Zygote` + `bionic` native properties (`sys.usb.*`, `init.svc.adbd`) while keeping Developer options and PC ADB fully active.
- ROM tree patches in `patches/` (`hardware/qcom-caf/sdm660/audio`, `system/tools/aidl`, `vendor/arrow`, `bionic`, `frameworks/base`, `packages/apps/Sharpener`).

## Quick Build Flow
```bash
mkdir -p ~/arrow13_ext && cd ~/arrow13_ext
repo init -u https://github.com/ArrowOS-HK/android_manifest -b arrow-13.1_ext --git-lfs
mkdir -p .repo/local_manifests
cp /path/to/arrowos-hk-wayne-a13/local_manifests/wayne.xml .repo/local_manifests/
repo sync -c --no-clone-bundle --no-tags -j"$(nproc)"
ROM_DIR=~/arrow13_ext /path/to/arrowos-hk-wayne-a13/scripts/apply_patches.sh
ROM_DIR=~/arrow13_ext /path/to/arrowos-hk-wayne-a13/scripts/build.sh
```
