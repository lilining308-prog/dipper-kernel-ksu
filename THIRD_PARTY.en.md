# Third-Party Notices

**English** | [中文](THIRD_PARTY.md)

| Component | Upstream | License | Form in this project |
|---|---|---|---|
| Kernel base | [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) `lineage-23.2` @ `2b66b144` | GPL-2.0 | referenced by link + patch overlay; base not copied |
| KernelSU-Next v3.2.0 (kernel side) | [KernelSU-Next/KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) | GPL-2.0 | patches 0001–0004, 0010 (upstream attribution kept) |
| Boeffla wakelock blocker v1.1.0 | andip71 | GPL-2.0 | patch 0011 (port, 4 adaptations, original notices kept) |
| Linux kernel (CIP baseline) | kernel.org / CIP | GPL-2.0 | indirectly via the base repository |
| KernelSU-Next manager APK | KernelSU-Next upstream releases | GPL-3.0 | **not distributed here**; upstream link only |

## Notes

1. All patch files retain original authorship and license notices (Signed-off-by / license headers). No upstream copyright information has been removed.
2. The four adaptations in the Boeffla port are listed in the patch description; the original author's credit is preserved.
3. This table stays consistent with README and COMPLIANCE; all three are updated together when artifacts change.
