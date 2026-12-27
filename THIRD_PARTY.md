# 第三方组件与合规声明 / Third-party components & compliance

本仓库(补丁与脚本)基于以下开源项目,遵守其各自许可证:

| 组件 | 来源 | 许可证 | 用途 |
|---|---|---|---|
| Linux 内核(小米 sdm845 基座) | [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) | GPL-2.0 | 内核源码基座(分支 lineage-23.2) |
| LineageOS 内核补丁 | LineageOS | GPL-2.0 | 基座内含 |
| KernelSU-Next v3.2.0 | [KernelSU-Next/KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) | 内核侧代码:GPL-2.0(补丁内 SPDX 头实测) | 内核级 root(移植提交,源码集成进内核) |
| SUSFS(SUSFS4KSU)v2.1.0 | [sidex15/susfs4ksu-module](https://github.com/sidex15/susfs4ksu-module) | 内核侧代码:GPL-2.0(补丁内 SPDX 头实测,全文无 AGPL 字样) | 内核级隐藏引擎(随 KernelSU-Next 提交集成)。⚠️ 上游用户态模块仓库为 AGPL-3.0,但**该模块未被内置、未被分发**,此处仅标注技术来源 |
| KernelSU-Next 管理器 APK | [KernelSU-Next/KernelSU-Next releases](https://github.com/KernelSU-Next/KernelSU-Next/releases) | GPL-3.0 | **不随仓库/Release 分发,仅提供上游链接** → 不产生 GPL-3.0 分发义务,仅此致谢 |
| AOSP mkbootimg / unpack_bootimg | Android Open Source Project | Apache-2.0 | boot 镜像打包工具(不随仓库分发) |
| Clang r563880c 工具链 | Android (AOSP/SA9990 镜像) | Apache-2.0 + LLVM Exception | 编译工具链(不随仓库分发) |

## 合规说明 / Compliance

1. 本仓库的补丁、构建脚本文档以 **GPL-2.0** 发布(与 Linux 内核一致);LICENSE 为全文。
2. 内核镜像(二进制产物)对应源码 = 上述内核基座(公开链接)+ 本仓库 `patches/` 全部补丁 + `build.sh`,可完整复现。
3. 集成进内核的 KSU/SUSFS 代码,其源文件 SPDX 许可头为 GPL-2.0(已实测),与本仓库许可一致;上游项目仓库级许可(GPL-3.0 / AGPL-3.0)适用于其用户态部分(如管理器 APK)。管理器 APK **仅提供链接、不做分发**,故不承担其 GPL-3.0 分发义务。
4. **本仓库与产物中不含任何 AGPL-3.0 代码**(全部 21 个补丁文本实测:AGPL 字样 0 处,SPDX 声明仅 GPL-2.0 系)。AGPL-3.0 的 susfs4ksu 用户态模块既未集成进内核,也未随仓库/Release 分发。

## 免责声明 / Disclaimer

刷机有风险,变砖自负。请务必先备份原厂 boot.img 并校验哈希。本镜像仅供学习研究。
Flashing custom kernels carries risk. Always keep a verified stock boot.img backup. For educational use only.
