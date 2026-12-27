# dipper-kernel-ksu

小米8(dipper)Halcyon 17 内核级 root:自编译内核 + KernelSU-Next + SUSFS 隐藏

Mi 8 (dipper) kernel for Halcyon 17 with built-in KernelSU-Next root and SUSFS hiding.

---

## 中文

### 📦 一键安装包

> **⚠️ 预发布包,尚未经过真机测试**——刷前务必备份原厂 boot.img 并校验哈希!

- **[MI8-dipper-Halcyon17-Root-OTA.zip(2.36G,一键直下)](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-Halcyon17-Root-OTA.zip)** —— 一个包 = Halcyon 17 完整系统 + 内核级 root(含管理器 APK 自动放置)
- 📌 适配:**小米 8(dipper),内核版本 4.19(非 GKI)——注意不是 4.9 内核**,且仅限 Halcyon 17.0
- 📌 前置条件:手机**固件底包为 Android 10 MIUI**(官方包内置固件校验,不满足会拒绝刷入;系统本身是 Android 17)
- ⚠️ **只能用 TWRP / OrangeFox 刷入**(包被修改过、无官方签名,官方 recovery 会拒收)
- SHA-256:`e3397c45535915b4c35854210987a7bc53ba3a18884d20d15800b8239a3337ee`(本地实测)

### 📦 开箱三件套(从零到 root 全流程下载)

| # | 东西 | 去哪下 | 说明 |
|---|---|---|---|
| 1 | **刷机包(基底 ROM)** | **[ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip(直链下载)](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)** | Halcyon 官方构建(更多版本: <https://get.hlcyn.org/builds/dipper>),先刷这个 |
| 2 | **root 内核** | 本仓库 [Releases](../../releases) | `MI8-root-kernel-boot.img`,刷完 ROM 再刷它 |
| 3 | **管理器 v3.2.0** | **[KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk)** | 必须 v3.2.0 配对版,装手机里管 root |

### 这是什么

给刷了 **Halcyon 17.0 (Calla Lily)** 的小米8(dipper)编译的内核镜像,内核内置:

- **KernelSU-Next v3.2.0** 内核级 root(非 GKI 老内核只能源码集成,没有通用刷入方案)
- **SUSFS v2.1.0** 内核级隐藏引擎(普通 root 检测器不可见)

### 产物(Releases)

- `MI8-root内核-boot.img` — 编译好的 boot 镜像,**唯一产物**
  - SHA-256: `cf4ec8e84bffe25f8b684502...`(完整值见 Release 说明)

### 刷入方法

1. 手机进**恢复模式**(音量加 + 电源键)
2. 把镜像推入并写入 boot 分区(以实际分区为准):

```sh
adb push MI8-root内核-boot.img /tmp/boot.img
adb shell dd if=/tmp/boot.img of=/dev/block/bootdevice/by-name/boot bs=1048576 conv=fsync
adb shell head -c $(stat -c%s /tmp/boot.img) /dev/block/bootdevice/by-name/boot | sha256sum  # 回读校验
```

3. 重启。**兜底**:务必先备份原厂 boot.img(哈希校验收口),变砖时同法写回即可。

### 配套管理器与模块

KernelSU-Next 管理器(**必须用 v3.2.0**,与内核版本配对,否则提示 "Kernel update required"):

- **直链下载(v3.2.0 配对版)**: [KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk)
- 全部版本(上游): <https://github.com/KernelSU-Next/KernelSU-Next/releases>
- 协议:GPL-3.0(本仓库仅分发说明,不内置该 APK)

**SUSFS 配置模块(susfs4ksu)**——隐藏引擎已在内核内置;要**细化隐藏规则**(伪装 uname/cmdline、隐藏挂载与内存映射等)需安装此模块:

- 下载(上游发布页,当前最新 **v1.5.2+_R28**,文件 `ksu_module_susfs_1.5.2+.zip`): <https://github.com/sidex15/susfs4ksu-module/releases>
- 协议:AGPL-3.0(本仓库**仅提供链接,不分发**该模块;详见 THIRD_PARTY.md)

### 从源码复现

1. 获取内核基座(见 THIRD_PARTY.md 的上游链接),检出**精确提交 `2b66b1447c467c764a62fb555ad73f460d03d4a2`**(lineage-23.2 分支)
2. 按序号应用 `patches/` 目录下的全部补丁:

```sh
git am patches/*.patch
```

3. 用 `build.sh` 编译(工具链建议 Clang r563880c;脚本内路径已改为相对脚本位置,可移植),打包时**务必带原厂 cmdline**(见 `configs/original-cmdline.txt`)——漏掉它会导致无限重启(实战教训)

---

## English

**Get everything**: 📦 [MI8-dipper-Halcyon17-Root-OTA.zip (2.36G one-click, PRE-RELEASE / NOT YET TESTED)](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-Halcyon17-Root-OTA.zip) — full system + root in one zip. **Mi 8 (dipper), Linux 4.19 kernel (non-GKI, NOT 4.9), Halcyon 17.0 only; flash with TWRP/OrangeFox only.** Or step by step: base ROM [ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip (direct download)](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip) from [Halcyon official builds](https://get.hlcyn.org/builds/dipper) → flash this kernel from [Releases](../../releases) → install manager [v3.2.0 APK](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk).

Kernel image for the Mi 8 (dipper) running Halcyon 17.0, with **KernelSU-Next v3.2.0** (kernel-level root, source-integrated for this non-GKI 4.19 kernel) and **SUSFS v2.1.0** (kernel-level hiding).

- **Artifact**: `MI8-root内核-boot.img` (the only deliverable, see Releases)
- **Flash** it to the `boot` partition from recovery (keep a stock boot.img backup for rescue)
- **Manager**: KernelSU-Next **v3.2.0** from [upstream releases](https://github.com/KernelSU-Next/KernelSU-Next/releases) (GPL-3.0, not bundled here)
- **SUSFS config module (susfs4ksu)**: the hiding engine is built into the kernel; install this module only to fine-tune hiding rules — get it from the [upstream releases](https://github.com/sidex15/susfs4ksu-module/releases) (latest **v1.5.2+_R28**, AGPL-3.0, linked but not redistributed here)
- **Reproduce**: base kernel (see THIRD_PARTY.md) + `git am patches/*.patch` + `build.sh`
- ⚠️ When repacking the boot image, **always include the original cmdline** (`configs/original-cmdline.txt`), or the device will bootloop.

## 许可 / License

**分层许可**:本仓库的原创文档与脚本以 **GPL-2.0** 发布(见 LICENSE);`patches/` 中源自 KernelSU-Next / SUSFS 的上游代码**保留其上游许可证 GPL-3.0**(个别文件明示 GPL-2.0 者从其头声明),不做降级主张。

第三方组件声明见 [THIRD_PARTY.md](THIRD_PARTY.md)。对应源码提供义务(GPL-2.0 §3(b) 书面要约):自最近一次发布之日起**至少三年内**,可通过本仓库 Issues 免费索取完整对应源码。
