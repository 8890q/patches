#!/bin/bash
# Original patch collection by acroreiser, 2026.
# Run from the LineageOS source root on an unpatched checkout.
set -euo pipefail

TOP_DIR="$PWD"
PATCH_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -d "$TOP_DIR/.repo" ]]; then
    echo "Run this script from the LineageOS source root." >&2
    exit 1
fi

apply_patches_for() {
    local project="$1"
    local patch
    local -a patches=("$PATCH_DIR/$project"/0*.patch)

    [[ -e "${patches[0]}" ]] || return 0
    echo "Patches for $project"
    for patch in "${patches[@]}"; do
        git -C "$TOP_DIR/$project" am -3 --ignore-whitespace "$patch"
    done
}

apply_patches_for bionic
apply_patches_for build/make
apply_patches_for build/release
apply_patches_for build/soong
apply_patches_for device/lineage/sepolicy
apply_patches_for external/wpa_supplicant_8
apply_patches_for frameworks/av
apply_patches_for frameworks/base
apply_patches_for frameworks/hardware/interfaces
apply_patches_for frameworks/native
apply_patches_for hardware/broadcom/wlan
apply_patches_for hardware/interfaces
apply_patches_for hardware/libhardware
apply_patches_for hardware/qcom-caf/common
apply_patches_for hardware/ril
apply_patches_for packages/modules/Connectivity
apply_patches_for packages/modules/Nfc
apply_patches_for system/core
apply_patches_for system/libhidl
apply_patches_for system/libhwbinder
apply_patches_for system/memory/libmeminfo
apply_patches_for system/memory/lmkd
apply_patches_for system/sepolicy
apply_patches_for system/tools/hidl
apply_patches_for system/tools/mkbootimg
apply_patches_for vendor/lineage

echo "done"
