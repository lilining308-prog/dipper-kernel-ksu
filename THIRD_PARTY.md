# 第三方组件与合规声明 / Third-party components & compliance

本仓库(补丁与脚本)基于以下开源项目,遵守其各自许可证:

| 组件 | 来源 | 许可证 | 用途 |
|---|---|---|---|
| Linux 内核(小米 sdm845 基座) | [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) | GPL-2.0 | 内核源码基座(分支 lineage-23.2) |
| LineageOS 内核补丁 | LineageOS | GPL-2.0 | 基座内含 |
| KernelSU-Next v3.2.0 | [KernelSU-Next/KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) | **GPL-3.0** | 内核级 root(18 个移植提交,源码集成进内核) |
| SUSFS(SUSFS4KSU)v2.1.0 | [sidex15/susfs4ksu-module](https://github.com/sidex15/susfs4ksu-module) | **AGPL-3.0** | 内核级隐藏引擎(随 KernelSU-Next 提交集成) |
| KernelSU-Next 管理器 APK | [KernelSU-Next/KernelSU-Next releases](https://github.com/KernelSU-Next/KernelSU-Next/releases) | GPL-3.0 | **不在本仓库分发**,仅提供上游下载链接 |
| AOSP mkbootimg / unpack_bootimg | Android Open Source Project | Apache-2.0 | boot 镜像打包工具(不随仓库分发) |
| Clang r563880c 工具链 | Android (AOSP/SA9990 镜像) | Apache-2.0 + LLVM Exception | 编译工具链(不随仓库分发) |

## 合规说明 / Compliance

1. 本仓库的补丁、构建脚本文档以 **GPL-2.0** 发布(与 Linux 内核一致);LICENSE 为全文。
2. 内核镜像(二进制产物)对应源码 = 上述内核基座(公开链接)+ 本仓库 `patches/` 全部补丁 + `build.sh`,可完整复现。
3. KernelSU-Next(内核代码 + 管理器)为 GPL-3.0 项目,SUSFS 为 AGPL-3.0 项目,其源码请前往上游获取;本仓库的移植补丁仅做集成,不改变其许可证。AGPL-3.0 的网络服务条款亦已遵守(本仓库公开全部对应源码)。
4. 管理器 APK 不随仓库/Release 分发,避免第三方二进制再分发义务,请至上游下载正版。

## 免责声明 / Disclaimer

刷机有风险,变砖自负。请务必先备份原厂 boot.img 并校验哈希。本镜像仅供学习研究。
Flashing custom kernels carries risk. Always keep a verified stock boot.img backup. For educational use only.
