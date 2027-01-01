# 第三方归属 / Third-Party Notices

**中文** | [English](THIRD_PARTY.en.md)

本项目分发物包含或基于以下第三方组件,逐件列明归属与许可:

| 组件 | 上游 | 许可 | 在本项目中的形态 |
|---|---|---|---|
| 内核基座 | [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) `lineage-23.2` @ `2b66b144` | GPL-2.0 | 以链接 + 补丁叠加方式引用,不复制基座 |
| KernelSU-Next v3.2.0(内核侧) | [KernelSU-Next/KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) | GPL-2.0 | 补丁 0001~0004、0010(含上游署名) |
| Boeffla wakelock blocker v1.1.0 | andip71 | GPL-2.0 | 补丁 0011(移植,4 处适配,原文标注保留) |
| Linux 内核(CIP 基线) | kernel.org / CIP | GPL-2.0 | 经基座仓库间接引用 |
| KernelSU-Next 管理器 APK | KernelSU-Next 上游发布页 | GPL-3.0 | **不随本仓库分发**;仅给上游链接 |

## 说明

1. 上述补丁文件内均保留原作者署名与许可标注(Signed-off-by / 许可头),未删除任何上游版权信息。
2. Boeffla 移植件的 4 处适配在补丁说明中列明;原作者署名保留。
3. 本表与 README、COMPLIANCE 口径一致;实物变更时同步更新。
