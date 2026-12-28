# Third-party components & compliance

[中文](THIRD_PARTY.md) | **English**

This repository (patches and scripts) is based on the following open-source projects and complies with their respective licenses:

| Component | Source | License | Purpose |
|---|---|---|---|
| Linux kernel (Xiaomi sdm845 base) | [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) | GPL-2.0 | Kernel source base (branch lineage-23.2) |
| LineageOS kernel patches | LineageOS | GPL-2.0 | Contained in the base |
| KernelSU-Next (kernel-side drivers) | the kernel/ directory of [KernelSU-Next/KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) | **GPL-2.0** (verified: upstream kernel/ ships its own GPL-2.0 LICENSE; the repo-root GPL-3.0 covers userspace). The patches add 65 new files (61 imported from KernelSU); `pkg_observer.c` states GPL-2.0, `scripts/min-tool-version.sh` states GPL-2.0-only, the rest have no SPDX header and follow upstream kernel/LICENSE (GPL-2.0). The imported content is a development snapshot after the v3.2.0 tag (kernel version code 33279); the exact corresponding source is the patches/ in this repository | Kernel-level root (porting commits, source-integrated into the kernel) |
| SUSFS (susfs4ksu, kernel patches) | [gitlab.com/simonpunk/susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu) | **GPL-3.0** (verified from upstream LICENSE text) | Kernel-level hiding engine, integrated with the KernelSU-Next commit, statically compiled into the kernel |
| susfs4ksu-module (userspace module, optional) | [sidex15/susfs4ksu-module](https://github.com/sidex15/susfs4ksu-module) | AGPL-3.0 | **Not built in, not distributed by this project** — source reference only |
| KernelSU-Next manager APK | [KernelSU-Next/KernelSU-Next releases](https://github.com/KernelSU-Next/KernelSU-Next/releases) | GPL-3.0 | **Distributed inside the one-click package (unmodified upstream)**; the repo/Release itself does not host the APK. Compliance for distribution: the zip includes the full GPL-3.0 text (file name COPYING.GPL3 inside the zip) and a three-year source offer (see 说明.txt in the zip); source = upstream tag v3.2.0 |
| AOSP mkbootimg / unpack_bootimg | Android Open Source Project | Apache-2.0 | boot image packaging tools (not distributed with the repo) |
| Clang r563880c toolchain | Android (AOSP/SA9990 mirror) | Apache-2.0 + LLVM Exception | Build toolchain (not distributed with the repo) |

## Compliance

1. The **original docs and scripts** of this repository are released under GPL-2.0, with LICENSE as the full text; the upstream code in `patches/` keeps its original license (see item 3, mainly GPL-3.0), and the full GPL-3.0 license text is included at [LICENSES/GPL-3.0.txt](LICENSES/GPL-3.0.txt).
2. The corresponding source of the kernel image (binary artifact) = the kernel base **pinned commit `2b66b1447c467c764a62fb555ad73f460d03d4a2`** (BayerischeMotorenWerke/android_kernel_xiaomi_sdm845, branch lineage-23.2) + all patches in this repository's `patches/` + `build.sh`. **The corresponding source is provided directly**: the [source/](source/) directory (complete kernel source tree + upstream source archives) and the README Source downloads links. The **GPL-2.0 §3(b) written offer** remains in force: for **at least three years** from the latest release, anyone requesting the complete corresponding source from this repository can obtain it for free via Issues (actual cost of transfer only).
3. **Layered licensing, honestly labeled**: LICENSE (GPL-2.0) applies to this repository's original docs and scripts; code in `patches/` originating from KernelSU-Next / SUSFS **keeps its upstream license GPL-3.0** (individual files explicitly stating GPL-2.0 follow their header declarations), with no downgrade claim. The compatibility question between upstream GPL-3.0 kernel code and a GPL-2.0-only kernel base is an upstream pre-existing situation; this repository only labels it honestly.
5. **SUSFS authorization inquiry (in progress)**: on 2026-12-28 an email was sent to the susfs4ksu author asking about authorization for distributing its GPL-3.0 kernel patches combined with a GPL-2.0-only kernel (evidence: see the image at the end of this document). **Deadline: 2027-01-11 (14 days)**: if no reply by then, this is classified as "asked, no reply" and the current disclosure stays as published; if authorized, the author's grant governs and the evidence is attached; if declined, we switch to distributing patches only or replacing the implementation. No second follow-up.
4. **This repository and its artifacts contain no AGPL-3.0 code** (full text scan of all 21 patches: 0 AGPL occurrences; among the 65 new files only 2 carry explicit SPDX, **both in the GPL-2.0 family, the rest header-less files follow upstream GPL-3.0** — consistent with item 3). The AGPL-3.0 susfs4ksu userspace module is neither integrated into the kernel nor distributed with the repo/Release.

## Disclaimer

Flashing custom kernels carries risk; a bricked device is your own responsibility. Always back up the stock boot.img and verify its hash first. This image is for learning and research only.
Flashing custom kernels carries risk. Always keep a verified stock boot.img backup. Provided for educational use.

---

Authorization inquiry email (sent 2026-12-28, evidence)

![Authorization inquiry email (sent 2026-12-28, evidence)](docs/evidence/2026-12-28-susfs-inquiry-sent.png)
