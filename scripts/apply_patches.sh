#!/usr/bin/env bash
set -euo pipefail

ROM_DIR="${ROM_DIR:-$HOME/arrow13_ext}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_DIR="$(cd "$SCRIPT_DIR/../patches" && pwd)"

apply_if_needed() {
    local target_dir="$1"
    local patch_file="$2"
    if git -C "$target_dir" apply --reverse --check "$patch_file" >/dev/null 2>&1; then
        echo "[skip] Already applied: $(basename "$patch_file") -> $target_dir"
    else
        echo "[apply] $(basename "$patch_file") -> $target_dir"
        git -C "$target_dir" apply "$patch_file"
    fi
}

apply_if_needed "$ROM_DIR/hardware/qcom-caf/sdm660/audio" "$PATCH_DIR/hardware_qcom-caf_sdm660_audio.patch"
apply_if_needed "$ROM_DIR/system/tools/aidl" "$PATCH_DIR/system_tools_aidl.patch"
apply_if_needed "$ROM_DIR/vendor/arrow" "$PATCH_DIR/vendor_arrow.patch"
apply_if_needed "$ROM_DIR/bionic" "$PATCH_DIR/bionic_hide_dev.patch"
apply_if_needed "$ROM_DIR/system/core" "$PATCH_DIR/system_core_hide_dev_bootloader.patch"
apply_if_needed "$ROM_DIR/frameworks/base" "$PATCH_DIR/frameworks_base_hide_dev.patch"
apply_if_needed "$ROM_DIR/packages/apps/Sharpener" "$PATCH_DIR/packages_apps_Sharpener_hide_dev.patch"
