# 合规审查报告 / Compliance Review Report

**项目**:dipper-kernel-ksu(小米 8 dipper / Halcyon 17 内核级 root 补丁集 + boot 镜像)
**审查方式**:独立第三方 AI 五轮互查 + 作者逐条实测整改
**结项日期**:2026-12-27
**最终判定**:**个人自用 / 学习研究场景——合规可用**;商业或企业引入——不建议(原因见"固有属性")

---

## 一、五轮整改对照

| 轮次 | 指出问题 | 整改动作 | 关键 commit | 终态 |
|---|---|---|---|---|
| 一 | ① 许可降级误标(把上游 GPL-3.0 内核代码标成 GPL-2.0 发布)② 源码可得性不严谨(无基座 commit、build.sh 硬编码路径) | 改分层许可如实标注(不降级);补基座精确提交;build.sh 改相对路径 | — | ✅ 闭环 |
| 二 | ① 新增文件数写 92(实为 65)② SPDX 文件名错(manager_observer.h 系 grep 误配)③ §3(b) 要约缺三年期限 ④ tag v1.0 源码包停在旧降级版 | 数字/文件名按实测勘误;补三年标准措辞;重打 v1.0 至最新提交 | 761958d(GitHub)/ 74e64421(Gitee) | ✅ 闭环 |
| 三 | 第 4 条"SPDX 仅 GPL-2.0 系"表述易误读 | 改为"仅 2 处明示 SPDX 均属 GPL-2.0 系,其余无头依上游 GPL-3.0,与第 3 条口径一致" | 6f4fa4ab 前一提交 | ✅ 闭环 |
| 四 | 被指 Release 说明缺 §3(b) 要约;复核时线上正文已含该要约段,双方记录不一致。为消除表述歧义,仍按审查建议升级措辞:补 Issues 直链,五要素齐(三年、任何第三方、入口、成本限定、精确 commit) | Release 正文(非 git) | ✅ 闭环 |
| 五 | 全项通过;审查方独立下载二进制拆解取证 | 无整改项 | — | ✅ **结项** |

## 二、终验要点(含审查方独立取证)

| 验证项 | 结果 |
|---|---|
| 许可证分层(原创 GPL-2.0 / 上游 GPL-3.0,不降级) | ✅ 通过 |
| 上游事实(65 个新增文件、SPDX 明示 2 处:pkg_observer.c GPL-2.0、min-tool-version.sh GPL-2.0-only) | ✅ 与双方实测一致 |
| 基座精确 commit `2b66b1447c467c764a62fb555ad73f460d03d4a2`(lineage-23.2 HEAD) | ✅ 可点开核查 |
| GPL-2.0 §3(b) 书面要约(至少三年、随二进制、含 Issues 直链) | ✅ 双平台 Release 正文 |
| tag 指向正确、发布后不移动(今后新版本一律 v1.1+) | ✅ |
| 无恶意代码 / 无隐私泄露 / 无 AGPL 混入(21 补丁全文扫描,AGPL 0 处) | ✅ |
| 二进制与源码对应 | ✅ SHA-256 `cf4ec8e8…781d6d9` 与声明一致;cmdline 与 `configs/original-cmdline.txt` 完全对应;内核内 KSU 特征 280 处 / SUSFS 系特征 147 处 |
| **产源链铁证** | ✅ 内核版本串 `…g5ae9decff464` 与补丁 0021 来源 commit `5ae9decff464…` 逐字符吻合——该 boot.img 确为应用本补丁集编译之产物 |

## 三、维护基线(今后更新只查三处)

| 检查项 | 基线值 | 变化含义 |
|---|---|---|
| tag 指向 | v1.0 → 761958d(GH)/ 74e64421(GT) | 有新发布(发新 tag,**永不移旧 tag**) |
| `patches/` 总字节 | 559,454(21 个补丁) | 代码变动,须重新互查 |
| Release 要约 | 含 Issues 直链 + "至少三年" | 合规底线变动 |

## 四、固有属性(不因文档改进而改变,亦非本仓库可解)

1. **SUSFS 反检测能力**(隐藏 kallsyms / spoof uname / 隐藏挂载)具两用性:个人隐私保护与企业安全审查天然冲突,**企业/商业引入始终不建议**;
2. **上游许可冲突**:KernelSU-Next(GPL-3.0)与小米内核基座(GPL-2.0-only)的兼容性问题属上游既存,本仓库已如实标注、不作降级主张;
3. **非可复现构建**:已达"特征自洽 + 产源链可证",但非逐字节可复现——社区内核普遍现状。

## 五、使用底线(实操)

先备份原厂 boot.img(哈希校验收口)→ 刷后回读校验 → 勿装于登录网银/公司账号的主机。仅供学习研究,变砖自负。

---
*本报告为合规审计证据文档,按惯例长期保留。*

## 六、追加整改(2026-12-27,审查第六轮)

① 修正 susfs 上游来源标注:内核补丁上游为 [gitlab.com/simonpunk/susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu)(GPL-3.0,LICENSE 原文实测),与未内置、未分发的 AGPL-3.0 用户态模块 sidex15/susfs4ksu-module 明确区分。
② 增加许可兼容性风险披露:README 许可段明示 GPL-2.0-only 基座与 GPL-3.0 补丁静态并入存在社区兼容性争议,项目仅限个人学习研究、不提供商用,并声明不保证该合并分发方式在法律层面无争议。
③ 完整 ROM 合并包(含小米/高通专有固件)因无公开转发授权,已下架,仅自用留档;对外只提供 32M 一键包,内含自编译 boot.img 与上游原版 APK,不含任何厂商分区。

---

## Abstract (English)

Five review rounds are closed: license layering fixed (no silent relicensing), source offers completed (base commit, patches, build.sh, three-year GPL-2.0 §3(b) offer on both platforms), tags immutable, and all claims verified against real artifacts (SHA-256, patch counts, SPDX markers).

Sixth-round addendum: (1) susfs source attribution corrected — the kernel patches come from gitlab.com/simonpunk/susfs4ksu (GPL-3.0), distinct from the undistributed AGPL-3.0 userspace module sidex15/susfs4ksu-module; (2) license compatibility risk disclosed — GPL-3.0 code is statically linked into a GPL-2.0-only kernel base, a combination the community considers disputed; this project is limited to personal learning/research, no commercial use, and does not claim the combination is legally uncontested; (3) the merged full-ROM package (containing proprietary vendor firmware) was taken offline because we have no permission to redistribute it — it is kept for personal use only; publicly we only ship the 32M one-click package (own kernel + unmodified upstream APK, no vendor partitions).

The GPL-2.0-only / GPL-3.0 incompatibility is inherited from upstream and cannot be fixed by documentation. This project's position is disclosure, clear attribution, bounded scope, and full compliance obligations — not a claim of resolution.
