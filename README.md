# dipper-kernel-ksu

小米 8(dipper)在 Halcyon 17 上用的自编译内核,内置 KernelSU-Next v3.2.0(root)和 SUSFS v2.1.0(隐藏)。内核版本 4.19.325,非 GKI。

Mi 8 (dipper) kernel for Halcyon 17, with KernelSU-Next and SUSFS built in.

## 下载

一键 root 包(预发布,未经实测):

[MI8-dipper-root-oneclick.zip](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-root-oneclick.zip) ,32M。刷完 Halcyon 之后用 TWRP 或 OrangeFox 刷这个,内核和管理器就位。注意几点:

- 只能用第三方 recovery(TWRP/OrangeFox)刷,官方 recovery 不认
- 只适用于 Halcyon 17.0,内核是 4.19 的,不是 4.9
- 刷之前把原厂 boot.img 备份好
- SHA-256: `1b704c222f06806e4ac9da8f0ee1386074873e8ed5de130825622cc20e68818b`
- 包里带了 KernelSU-Next 管理器 APK(上游原版),按 GPL-3.0 分发,包内附许可全文和源码要约

完整 ROM 请到 [Halcyon 官方构建站](https://get.hlcyn.org/builds/dipper) 下载。官方包里含小米/高通的私有固件,没有授权我们不公开转发,只给官方链接。

分步刷的话需要三样东西:

1. ROM,去 [Halcyon 官方构建站](https://get.hlcyn.org/builds/dipper) 拿,[这里也可以直接下](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)
2. 内核,[Releases](../../releases) 里的 `MI8-root-kernel-boot.img`,SHA-256 `cf4ec8e84bffe25f8b68450298740f75593db7f6c76bf48229657d06e781d6d9`
3. 管理器,[KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk)。版本必须是 v3.2.0,跟内核配对,换了别的会提示 Kernel update required。这个 APK 是上游原版,GPL-3.0。仓库和 Release 里不放它,但一键安装包里带了它的原版,并按 GPL-3.0 在包内附了许可证全文和源码要约(见包内 CHANGES-OTA.txt)

SUSFS 模块,想调隐藏细节(伪装 uname、隐藏挂载和内存映射这些)才需要装,不装的话隐藏引擎也在内核里跑着。去 [sidex15/susfs4ksu-module 的发布页](https://github.com/sidex15/susfs4ksu-module/releases) 下,当前最新是 v1.5.2+_R28。AGPL-3.0,同样只给链接。

## 刷入

恢复模式下把镜像写进 boot 分区就行,以实际分区为准:

```sh
adb push MI8-root-kernel-boot.img /tmp/boot.img
adb shell dd if=/tmp/boot.img of=/dev/block/bootdevice/by-name/boot bs=1048576 conv=fsync
adb shell head -c $(stat -c%s /tmp/boot.img) /dev/block/bootdevice/by-name/boot | sha256sum
```

最后那条是回读校验,对上哈希再重启。变砖了就把备份的原厂 boot.img 用同样方式写回去。

## 从源码编译

基座是 [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) 的 lineage-23.2 分支,精确到提交 `2b66b1447c467c764a62fb555ad73f460d03d4a2`。检出之后按顺序打 `patches/` 里的 21 个补丁:

```sh
git am patches/*.patch
```

然后用 `build.sh` 编,工具链建议 Clang r563880c。打包的时候记得带上原厂 cmdline(`configs/original-cmdline.txt`),漏了会无限重启,这个坑我自己踩过。

## 改动说明

之前自己做过一个"完整系统加 root"的合并包:在官方包(ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)基础上改,2026-12-27 动工,只动三处,其余文件逐字节没碰。因为完整 ROM 里的厂商固件没有公开转发的授权,这个合并包只自用留档、不公开分发,改动点留个底:

1. `boot.img` 换成自编译的 root 内核(里面的 ramdisk 和 cmdline 跟官方逐字节一致)
2. `META-INF/com/google/android/updater-script` 末尾追加三行,官方原有各行没改:释放管理器 APK 到 /sdcard/Download/ 并提示开机安装
3. 新增三个文件:KernelSU-Next 管理器 APK(上游原版)、COPYING.GPL3、CHANGES-OTA.txt(改动清单)

想自己动手做同样事情的,照这三处改就行——但请仅限个人自用,改完的包不要对外转发。

## 实测

Release 里的 boot.img 刷过真机,开机和 root 都正常,下面这张是当时管理器的截图。(截图里的 "Kernel update required" 是当时管理器版本装错了,如果你装的是对应版本的管理器,就不会有这个报错。)

![KernelSU-Next 管理器,显示工作中](manager-working.png)

## 许可

许可说明:
本项目内核基座基于 Linux 内核,为 GPL-2.0-only;内置 KernelSU-Next、susfs4ksu 补丁代码为 GPL-3.0(静态编入内核)。开源社区对于 GPL-2.0-only 内核静态并入 GPL-3.0 代码存在许可兼容性争议。
本项目仅用于个人学习、研究,不提供商用,使用者自行知悉该许可风险。
各上游代码版权、许可声明均保留;如需对应源码,可查看仓库内补丁、上游仓库链接及源码索取承诺。
本项目不保证该合并分发方式在法律层面无争议,如无法接受该风险,请不要使用、分发本内核。

原创的文档和脚本是 GPL-2.0,见 LICENSE。补丁里来自 KernelSU-Next 和 SUSFS 的代码保留上游的 GPL-3.0,不做降级声明,GPL-3.0 许可证全文见 LICENSES/GPL-3.0.txt,细节在 [THIRD_PARTY.md](THIRD_PARTY.md)。补丁中上游原有的版权和 SPDX 注释原样保留,没有删改。

二进制的对应源码就是上面的基座提交加补丁加 build.sh。按 GPL-2.0 §3(b),从最近一次发布起三年内,通过本仓库 Issues 可以免费索取完整源码,只收实际传递成本。

本镜像仅供学习研究,刷机变砖自负。

---

## English

Self-compiled kernel for the Mi 8 (dipper) running Halcyon 17, with KernelSU-Next v3.2.0 (kernel-level root) and SUSFS v2.1.0 (hiding) built in. Kernel version 4.19.325, non-GKI.

### Downloads

One-click root package (pre-release, not yet tested):

[MI8-dipper-root-oneclick.zip](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-root-oneclick.zip), 32M. Flash Halcyon first, then flash this from TWRP/OrangeFox — kernel and manager are done in one go. Notes:

- Flash it with a custom recovery (TWRP/OrangeFox) only; the stock recovery rejects it.
- For Halcyon 17.0 only. This is a 4.19 kernel, not 4.9.
- Back up your stock boot.img first.
- SHA-256: `1b704c222f06806e4ac9da8f0ee1386074873e8ed5de130825622cc20e68818b`
- The zip bundles the unmodified upstream KernelSU-Next manager APK, distributed under GPL-3.0 with license text and a source offer included in the zip.

The full ROM is not redistributed here: it contains proprietary Xiaomi/Qualcomm firmware that we have no permission to forward. Get it from the official [Halcyon builds page](https://get.hlcyn.org/builds/dipper).

Flashing step by step takes three things:

1. The ROM from the [official builds page](https://get.hlcyn.org/builds/dipper), or [direct download](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)
2. The kernel: `MI8-root-kernel-boot.img` from [Releases](../../releases), SHA-256 `cf4ec8e84bffe25f8b68450298740f75593db7f6c76bf48229657d06e781d6d9`
3. The manager: [KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk). It must be v3.2.0 to match the kernel — other versions show "Kernel update required".

The SUSFS module is optional: the hiding engine already runs in the kernel; install the module only to fine-tune hiding rules. Get it from [sidex15/susfs4ksu-module releases](https://github.com/sidex15/susfs4ksu-module/releases) (latest v1.5.2+_R28). Linked, not redistributed here.

### Flashing

Write the image to the boot partition from recovery — use your actual partition path:

```sh
adb push MI8-root-kernel-boot.img /tmp/boot.img
adb shell dd if=/tmp/boot.img of=/dev/block/bootdevice/by-name/boot bs=1048576 conv=fsync
adb shell head -c $(stat -c%s /tmp/boot.img) /dev/block/bootdevice/by-name/boot | sha256sum
```

The last line reads the partition back — only reboot once the hash matches. If it bricks, write your stock boot.img back the same way.

### Building from source

The base is [BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845), lineage-23.2 branch, pinned to commit `2b66b1447c467c764a62fb555ad73f460d03d4a2`. Check it out, apply the 21 patches in `patches/` in order:

```sh
git am patches/*.patch
```

Then build with `build.sh`; Clang r563880c is the recommended toolchain. When packaging, include the stock cmdline (`configs/original-cmdline.txt`) — missing it means a bootloop. I learned that the hard way.

### What changed in the merged ROM package (kept for the record)

I once built a "full system + root" merged package on top of the official OTA (2026-12-27): only three changes, everything else byte-identical. Because the proprietary firmware in a full ROM cannot be publicly redistributed without permission, that merged package is kept for personal use only and is not distributed. The changes, for the record:

1. `boot.img` replaced with the self-compiled root kernel (ramdisk and cmdline byte-identical to stock)
2. Three lines appended to `META-INF/com/google/android/updater-script`, after all stock lines run: drop the manager APK to /sdcard/Download/ and prompt to install after boot
3. Three files added: the KernelSU-Next manager APK (unmodified upstream), COPYING.GPL3, CHANGES-OTA.txt

If you want to do the same yourself, follow those three changes — for personal use only; do not forward the modified package.

### Test note

The boot.img in Releases was flashed on a real device: it boots and root works. The screenshot below is from that test. (The "Kernel update required" bar in it is because the wrong manager version was installed at the time; with the matching manager it does not appear.)

### License

License notice: this project's kernel base is the Linux kernel, GPL-2.0-only; the built-in KernelSU-Next and susfs4ksu patch code is GPL-3.0 (statically linked into the kernel). There is a known license compatibility dispute in the community about statically combining GPL-3.0 code into a GPL-2.0-only kernel. This project is for personal learning and research only; commercial use is not offered; users acknowledge this license risk. All upstream copyright and license notices are preserved; for corresponding sources see the patches in this repo, the upstream links, and the source offer. This project does not claim the combined distribution is legally uncontested — if you cannot accept this risk, do not use or distribute this kernel.

Original docs and scripts are GPL-2.0 (see LICENSE). Upstream code from KernelSU-Next and SUSFS in the patches keeps its GPL-3.0, without relicensing; full GPL-3.0 text at [LICENSES/GPL-3.0.txt](LICENSES/GPL-3.0.txt), details in [THIRD_PARTY.md](THIRD_PARTY.md). Upstream copyright and SPDX headers are preserved untouched.

The corresponding source of the binary is the base commit plus the patches plus build.sh. Under GPL-2.0 §3(b), for at least three years from the latest release the complete source can be requested for free (cost of transfer only) via this repo's Issues.

This image is for personal learning and research only. Flash at your own risk.
