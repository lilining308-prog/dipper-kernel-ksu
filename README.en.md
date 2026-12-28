# dipper-kernel-ksu

[中文](README.md) | **English**

Self-compiled kernel for the Mi 8 (dipper) running Halcyon 17, with KernelSU-Next v3.2.0 (kernel-level root) and SUSFS v2.1.0 (hiding) built in. Kernel version 4.19.325, non-GKI.

## Downloads

One-click root package (pre-release):

**Status, clearly: the zip as a whole has NOT been tested yet; but the boot.img inside is the very kernel that has been flashed on a real device, booted successfully, and delivered root** — proof in the screenshot under [Test note](#test-note) at the bottom.

[MI8-dipper-root-oneclick.zip](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-root-oneclick.zip), 32M. Flash Halcyon first, then flash this from TWRP or OrangeFox — kernel and manager are done in one go. Notes:

- Flash it with a custom recovery (TWRP/OrangeFox) only; the stock recovery rejects it.
- For Halcyon 17.0 only. This is a 4.19 kernel, not 4.9.
- Back up your stock boot.img first.
- SHA-256: `0f866f025d6f2b6685e82336cde0b65c517528c019aefaa4c73ffe64ec1688ec`
- The zip bundles the KernelSU-Next manager APK (unmodified upstream), distributed under GPL-3.0 with the full license text and a source offer included in the zip.

The full ROM is not redistributed here. Get it from the [official Halcyon builds page](https://get.hlcyn.org/builds/dipper). The official package contains proprietary Xiaomi/Qualcomm firmware; without permission we do not forward it publicly, we only link to the official source.

Flashing step by step takes three things:

1. The ROM — get it from the [official Halcyon builds page](https://get.hlcyn.org/builds/dipper), or [direct download here](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)
2. The kernel — `MI8-root-kernel-boot.img` from [Releases](../../releases), SHA-256 `cf4ec8e84bffe25f8b68450298740f75593db7f6c76bf48229657d06e781d6d9`
3. The manager — [KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk). Use this v3.2.0 (33129) paired build (verified working); newer managers (e.g. v3.4.2) show "Kernel update required". This APK is unmodified upstream, GPL-3.0. The repo and Release do not host it, but the one-click package bundles the original and, per GPL-3.0, includes the full license text and a source offer inside the zip (see 说明.txt in the zip).

The SUSFS module is only needed if you want to fine-tune hiding rules (spoofing uname, hiding mounts and memory mappings, and so on) — without it the hiding engine still runs in the kernel. Get it from the [sidex15/susfs4ksu-module releases page](https://github.com/sidex15/susfs4ksu-module/releases), currently v1.5.2+_R28. AGPL-3.0, likewise linked only.

## Flashing

From recovery, write the image into the boot partition — use your actual partition path:

```sh
adb push MI8-root-kernel-boot.img /tmp/boot.img
adb shell dd if=/tmp/boot.img of=/dev/block/bootdevice/by-name/boot bs=1048576 conv=fsync
adb shell head -c $(stat -c%s /tmp/boot.img) /dev/block/bootdevice/by-name/boot | sha256sum
```

The last line reads the partition back — only reboot once the hash matches. If it bricks, write your backed-up stock boot.img back the same way.

## Building from source

The base is [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845), lineage-23.2 branch, pinned to commit `2b66b1447c467c764a62fb555ad73f460d03d4a2`. After checking it out, apply the 21 patches in `patches/` in order:

```sh
git am patches/*.patch
```

Then build with `build.sh`; Clang r563880c is the recommended toolchain. When packaging, include the stock cmdline (`configs/original-cmdline.txt`) — missing it means a bootloop. I hit that pitfall myself.

## Changes (merged ROM package)

I once made a "full system + root" merged package on top of the official OTA (ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip), started 2026-12-27: only three changes, everything else byte-identical. Because the vendor firmware in a full ROM has no permission for public redistribution, this merged package is kept for personal use only and is not publicly distributed. The changes, for the record:

1. `boot.img` replaced with the self-compiled root kernel (the ramdisk and cmdline inside are byte-identical to stock)
2. Three lines appended to the end of `META-INF/com/google/android/updater-script`; no stock line was modified: drop the manager APK to /sdcard/Download/ and prompt to install it after boot
3. Three files added: the KernelSU-Next manager APK (unmodified upstream), COPYING.GPL3, CHANGES-OTA.txt (change list)

If you want to do the same yourself, follow these three changes — but for personal use only; do not forward the modified package.

## Test note

The boot.img in Releases was flashed on a real device: it boots and root works. Below is the manager screenshot from that test. (The "Kernel update required" bar in the screenshot is because the wrong manager version was installed at the time; with the matching manager version this warning does not appear.)

![KernelSU-Next manager showing working](manager-working.png)

## License

License notice:
This project's kernel base is based on the Linux kernel, GPL-2.0-only. The built-in code comes in two parts: the KernelSU-Next kernel-side drivers are **GPL-2.0** (verified: upstream's kernel/ directory ships its own GPL-2.0 LICENSE); the susfs4ksu patches are **GPL-3.0** (statically compiled into the kernel). The open-source community has a license compatibility dispute over statically combining GPL-3.0 code into a GPL-2.0-only kernel (here, the SUSFS part).
This project is provided for personal learning, research and testing. Note: downstream commercial redistribution may trigger license-compatibility issues; users assume that risk.
All upstream copyright and license notices are preserved. The corresponding source is provided directly: see the "Source downloads" section below and the [source/](source/) directory (complete kernel source tree + upstream sources, reassembly in source/README.txt); the three-year source offer remains in force as a backup.
This project does not guarantee that this combined distribution is legally uncontested; if you cannot accept this risk, do not use or distribute this kernel.
Authorization for distributing the SUSFS combination has been requested from the upstream author (sent 2026-12-28, deadline 2027-01-11; until a reply, the current disclosure stands, no second follow-up).

Original docs and scripts are GPL-2.0, see LICENSE. In the patches, the KernelSU-Next kernel-side code is GPL-2.0 per upstream kernel/LICENSE, and the SUSFS code is GPL-3.0 per upstream — both keep their original statements, neither is relabeled. GPL-2.0 full text: LICENSE and LICENSES/GPL-2.0.txt; GPL-3.0 full text: LICENSES/GPL-3.0.txt; details in [THIRD_PARTY.en.md](THIRD_PARTY.en.md). Upstream copyright and SPDX comments in the patches are preserved untouched.

The corresponding source of the binary = the base commit above + the 21 patches + build.sh, **now packaged and provided directly** (see the Source downloads section and the source/ directory). Under GPL-2.0 §3(b), for three years from the latest release the complete corresponding source can still be requested for free via this repository's Issues, at actual cost of transfer only.

This image is provided for learning and research; flash at your own risk.

## Source downloads

The corresponding source is hosted right here — no need to wait for an Issues reply. Every R2 direct link also has a **repo backup** in the [source/](source/) directory (the large one is split into three parts; reassembly instructions in [source/README.txt](source/README.txt)) — if a link ever dies, the repo still has you covered:

- Complete kernel source tree (the exact tree that produced boot.img, base + 21 patches merged): [kernel-source-full-tree.tar.gz](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/kernel-source-full-tree.tar.gz) (203M) — SHA-256 `85dc609a256ed41f2e2d3af1acdb30e11b1bf9544bbf89ab410c23ed734cd99d`
- KernelSU-Next v3.2.0 source (corresponding source of the manager APK; repo GPL-3.0, kernel/ part GPL-2.0): [ksun-v3.2.0-source.tar.gz](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/ksun-v3.2.0-source.tar.gz) (3.8M)
- susfs4ksu source (upstream of the hiding engine patches, GPL-3.0): [susfs4ksu-source.tar.gz](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/susfs4ksu-source.tar.gz) (364K)
- Source delivery manifest (hashes and notes): [SOURCE-MANIFEST.txt](SOURCE-MANIFEST.txt)

---

Authorization inquiry email (sent 2026-12-28, evidence; screenshot taken 2026-12-28 19:34)

![Authorization inquiry email (sent 2026-12-28, evidence; screenshot taken 2026-12-28 19:34)](docs/evidence/2026-12-28-susfs-inquiry-sent.png)
