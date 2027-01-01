# dipper-kernel-ksu (KernelSU root patch set for Mi 8)

**English** | [中文](README.md)

Kernel-level root for Xiaomi Mi 8 (dipper / sdm845): **KernelSU-Next v3.2.0 + tuning config + Boeffla wakelock blocker**, with a flashable boot image (see Releases).

- **Scope**: personal use / learning, research and testing
- **Licensing**: all distributed components are GPL-2.0 family (see [Compliance](COMPLIANCE.en.md) and [Third-Party Notices](THIRD_PARTY.en.md))

## Components

| Component | License | Notes |
|---|---|---|
| Kernel patch set (11 patches) | GPL-2.0 | `patches/` |
| KernelSU-Next v3.2.0 (kernel side) | GPL-2.0 | patches 0001–0004, 0010 |
| Boeffla wakelock blocker | GPL-2.0 | patch 0011, ported from andip71 v1.1.0 |
| Kernel build config | GPL-2.0 | `kernel-config.cfg` |
| boot image (Releases) | GPL-2.0 | built from the sources above |

> The KernelSU-Next **manager APK is GPL-3.0 and distributed separately**: it is not included in this repository or Releases. Get it from the [upstream releases](https://github.com/KernelSU-Next/KernelSU-Next/releases); its source is in the upstream repository.

## Reproduction

1. **Check out the base**: [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) branch `lineage-23.2`, exactly at commit `2b66b1447c467c764a62fb555ad73f460d03d4a2`.
2. **Apply patches** in order: `git am patches/*.patch`
3. **Merge config**: `scripts/kconfig/merge_config.sh -m .config kernel-config.cfg && make ARCH=arm64 olddefconfig`
4. **Build** (clang r563880c + ld.lld): `bash build.sh`
5. **Pack boot.img** using the tested packaging box (Xiaomi boot header + kernel + ramdisk); see comments in `build.sh`.

## Source offer (GPL §3(b))

If you need the complete corresponding source of this distribution (including the exact base commit and all patches), open an issue in this repository. Offer valid for three years, electronic copy, free of charge.

## Statements

- No Xiaomi/Qualcomm proprietary firmware or partitions are included. For a complete OS see the [official Halcyon build site](https://get.hlcyn.org/builds/dipper).
- Historical versions (v1.x) included GPL-3.0 components (the SUSFS family); they have all been removed. Current versions (v2.x onward) distribute only GPL-2.0-family components. Historical tags are kept as-is to preserve the record.

[Compliance](COMPLIANCE.en.md) · [Third-Party Notices](THIRD_PARTY.en.md) · [LICENSE](LICENSE)
