# Exynos 8890 patches for LineageOS 24.0

For Galaxy S7 (`herolte`) and S7 edge (`hero2lte`).

The manifest uses SSH for all `8890q` repositories through LineageOS's existing
`private` remote. Device, kernel, vendor, policy and Samsung HAL repositories use
`lineage-24.0`. The five Samsung BSP repositories use `lineage-23.2` because
they have no `lineage-24.0` branch.

From a new source directory:

```sh
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0
git clone -b lineage-24.0 git@github.com:8890q/patches.git legacy_support_patches
mkdir -p .repo/local_manifests
cp legacy_support_patches/local_manifests/roomservice.xml .repo/local_manifests/
repo sync -j4
git -C kernel/samsung/universal8890 submodule update --init --recursive
bash legacy_support_patches/apply.sh
```

Apply once to an unpatched checkout. Run the script from the source root.
It stops if a patch fails. Patch authors are preserved by `git am`.

The kernel repository is `8890q/android_kernel_samsung_universal8890`.
The historical patches under `kernel/` are already in that repository and
are not applied by the script.

All 65 active ROM commits are exported here. Their series reproduce the
server's current source trees and apply to the published upstream revisions
checked on 2026-12-29. No ROM build was run for this audit.
`patches.json`, `series.tsv` and `SHA256SUMS` record the patch inventory.

`build_helpers/` preserves the server's optional `hero.sh`, `edge.sh` and
`lk_inc.mk` files. Copy the files you use to the source root; signing keys are
not included. The old disabled PhhIms experiment is not part of this build;
the current device tree uses AOSP ImsStack through `hardware/lineage/generic-ims`.
