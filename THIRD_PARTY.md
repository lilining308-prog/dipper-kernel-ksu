# 第三方组件与合规声明 / Third-party components & compliance

**中文** | [English](THIRD_PARTY.en.md)

本仓库(补丁与脚本)基于以下开源项目,遵守其各自许可证:

| 组件 | 来源 | 许可证 | 用途 |
|---|---|---|---|
| Linux 内核(小米 sdm845 基座) | [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) | GPL-2.0 | 内核源码基座(分支 lineage-23.2) |
| LineageOS 内核补丁 | LineageOS | GPL-2.0 | 基座内含 |
| KernelSU-Next(内核侧驱动) | [KernelSU-Next/KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) 的 kernel/ 目录 | **GPL-2.0**(上游 kernel/ 目录自带 GPL-2.0 LICENSE,实测;仓库根 LICENSE 的 GPL-3.0 管用户态部分)。补丁新增 65 个文件(KSU 导入 61 个),`pkg_observer.c` 明示 GPL-2.0、`scripts/min-tool-version.sh` 明示 GPL-2.0-only,其余无 SPDX 头、依上游 kernel/LICENSE(GPL-2.0)。导入内容为 v3.2.0 标签之后的开发快照(内核版本码 33279),精确对应源码以本仓库 patches/ 为准 | 内核级 root(移植提交,源码集成进内核) |
| SUSFS(susfs4ksu,内核补丁) | [gitlab.com/simonpunk/susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu) | **GPL-3.0**(LICENSE 原文实测) | 内核级隐藏引擎,随 KernelSU-Next 提交集成、静态编入内核 |
| susfs4ksu-module(用户态模块,可选) | [sidex15/susfs4ksu-module](https://github.com/sidex15/susfs4ksu-module) | AGPL-3.0 | **本项目未内置、未分发该模块**,仅标注来源 |
| KernelSU-Next 管理器 APK | [KernelSU-Next/KernelSU-Next releases](https://github.com/KernelSU-Next/KernelSU-Next/releases) | GPL-3.0 | **随一键安装包分发(上游原版,未修改)**;仓库/Release 本体不放该 APK。分发合规:包内附 GPL-3.0 全文(包内文件名 COPYING.GPL3)与对应源码三年要约(见包内 说明.txt),源码 = 上游标签 v3.2.0 |
| AOSP mkbootimg / unpack_bootimg | Android Open Source Project | Apache-2.0 | boot 镜像打包工具(不随仓库分发) |
| Clang r563880c 工具链 | Android (AOSP/SA9990 镜像) | Apache-2.0 + LLVM Exception | 编译工具链(不随仓库分发) |

## 合规说明 / Compliance

1. 本仓库的**原创文档与脚本**以 GPL-2.0 发布,LICENSE 为全文;`patches/` 中的上游代码按其原许可(见第 3 条,以 GPL-3.0 为主),GPL-3.0 许可证全文随附于 [LICENSES/GPL-3.0.txt](LICENSES/GPL-3.0.txt)。
2. 内核镜像(二进制产物)对应源码 = 内核基座**精确提交 `2b66b1447c467c764a62fb555ad73f460d03d4a2`**(BayerischeMotorenWerke/android_kernel_xiaomi_sdm845,分支 lineage-23.2)+ 本仓库 `patches/` 全部补丁 + `build.sh`。**对应源码已直接提供**:仓库 [source/](source/) 目录(完整内核源码树 + 上游源码包)与 README 源码下载区直链。**GPL-2.0 §3(b) 书面要约**继续有效:自最近一次发布之日起**至少三年内**,任何向本仓库索取完整对应源码者,均可通过 Issues 免费获取(仅收实际传递成本)。
3. **分层许可,如实标注**:LICENSE(GPL-2.0)适用于本仓库的原创文档与脚本;`patches/` 中源自 KernelSU-Next / SUSFS 的代码**保留其上游许可证 GPL-3.0**(个别文件明示 GPL-2.0 者从其头声明),不做降级主张。上游 GPL-3.0 内核代码与 GPL-2.0-only 内核基座的兼容性问题属上游项目既存情况,本仓库仅如实标注。
5. **SUSFS 授权询问(进行中)**:2026-12-28 已致信 susfs4ksu 作者,询问其 GPL-3.0 内核补丁与 GPL-2.0-only 内核组合分发的授权事宜(邮件存证:[草稿](docs/evidence/2026-12-28-susfs-inquiry-draft.png) / [已发送](docs/evidence/2026-12-28-susfs-inquiry-sent.png))。**限期至 2027-01-11(14 天)**:到期未获回复即定性为"已询问、未获回复",维持现有披露口径发布;若获授权,以作者授权为准并附存证;若被拒绝,改为仅分发补丁源码或替换实现。不做二次催问。
4. **本仓库与产物中不含任何 AGPL-3.0 代码**(全部 21 个补丁文本实测:AGPL 字样 0 处;新增 65 个文件中仅 2 处明示 SPDX,**均属 GPL-2.0 系,其余无头文件依上游 GPL-3.0**——与第 3 条口径一致)。AGPL-3.0 的 susfs4ksu 用户态模块既未集成进内核,也未随仓库/Release 分发。

## 免责声明 / Disclaimer

刷机有风险,变砖自负。请务必先备份原厂 boot.img 并校验哈希。本镜像为学习研究用途提供。
Flashing custom kernels carries risk. Always keep a verified stock boot.img backup. For educational use only.

---

授权询问邮件(2026-12-28 已发送,存证)

![授权询问邮件(2026-12-28 已发送,存证)](docs/evidence/2026-12-28-susfs-inquiry-sent.png)
