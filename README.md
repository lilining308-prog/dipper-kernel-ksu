# dipper-kernel-ksu

**中文** | [English](README.en.md)

小米 8(dipper)在 Halcyon 17 上用的自编译内核,内置 KernelSU-Next v3.2.0(root)和 SUSFS v2.1.0(隐藏)。内核版本 4.19.325,非 GKI。

Mi 8 (dipper) kernel for Halcyon 17, with KernelSU-Next and SUSFS built in.

## 下载

一键 root 包(预发布):

**先说清楚状态:这个 zip 整包的刷入流程还没实测过;但包里那颗 boot.img 是已经真机刷入、成功开机并拿到 root 的内核**——实测证据见文末 [实测](#实测) 一节的管理器截图。

[MI8-dipper-root-oneclick.zip](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-root-oneclick.zip) ,32M。刷完 Halcyon 之后用 TWRP 或 OrangeFox 刷这个,内核和管理器就位。注意几点:

- 只能用第三方 recovery(TWRP/OrangeFox)刷,官方 recovery 不认
- 只适用于 Halcyon 17.0,内核是 4.19 的,不是 4.9
- 刷之前把原厂 boot.img 备份好
- SHA-256: `0f866f025d6f2b6685e82336cde0b65c517528c019aefaa4c73ffe64ec1688ec`
- 包里带了 KernelSU-Next 管理器 APK(上游原版),按 GPL-3.0 分发,包内附许可全文和源码要约

完整 ROM 请到 [Halcyon 官方构建站](https://get.hlcyn.org/builds/dipper) 下载。官方包里含小米/高通的私有固件,没有授权我们不公开转发,只给官方链接。

分步刷的话需要三样东西:

1. ROM,去 [Halcyon 官方构建站](https://get.hlcyn.org/builds/dipper) 拿,[这里也可以直接下](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)
2. 内核,[Releases](../../releases) 里的 `MI8-root-kernel-boot.img`,SHA-256 `cf4ec8e84bffe25f8b68450298740f75593db7f6c76bf48229657d06e781d6d9`
3. 管理器,[KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk)。配套用这个 v3.2.0 (33129) 配对版(实测可用);换了更新的管理器(如 v3.4.2)会提示 Kernel update required。这个 APK 是上游原版,GPL-3.0。仓库和 Release 里不放它,但一键安装包里带了它的原版,并按 GPL-3.0 在包内附了许可证全文和源码要约(见包内 说明.txt)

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
本项目内核基座基于 Linux 内核,为 GPL-2.0-only。内置代码分两块:KernelSU-Next 内核侧驱动为 **GPL-2.0**(上游 kernel/ 目录自带 GPL-2.0 LICENSE,实测);susfs4ksu 补丁为 **GPL-3.0**(静态编入内核)。开源社区对于 GPL-2.0-only 内核静态并入 GPL-3.0 代码(此处即 SUSFS 部分)存在许可兼容性争议。
本项目面向个人学习、研究与测试发布;请注意:下游商用再分发可能触发许可兼容性问题,相关风险由使用者自行承担。
各上游代码版权、许可声明均保留。对应源码已直接提供:见下方"源码下载"区与仓库 [source/](source/) 目录(完整内核源码树 + 上游源码,拼回方法见 source/README.txt);三年源码索取承诺继续有效,作为补充兜底。
本项目不保证该合并分发方式在法律层面无争议,如无法接受该风险,请不要使用、分发本内核。
SUSFS 组合分发的授权已向上游作者询问(2026-12-28 发出,限期至 2027-01-11;未获回复前维持现状披露,不二次催问)。

原创的文档和脚本是 GPL-2.0,见 LICENSE。补丁里 KernelSU-Next 内核侧代码按上游 kernel/LICENSE 为 GPL-2.0,SUSFS 代码按上游为 GPL-3.0,均保留原声明不改标。GPL-2.0 全文见 LICENSE 与 LICENSES/GPL-2.0.txt,GPL-3.0 全文见 LICENSES/GPL-3.0.txt,细节在 [THIRD_PARTY.md](THIRD_PARTY.md)。补丁中上游原有的版权和 SPDX 注释原样保留,没有删改。

二进制的对应源码 = 基座提交 + 21 个补丁 + build.sh,**现已完整打包直接提供**(见"源码下载"区与 source/ 目录)。按 GPL-2.0 §3(b),从最近一次发布起三年内,通过本仓库 Issues 仍可免费索取完整源码,只收实际传递成本。

本镜像为学习研究用途提供,刷机变砖自负。

## 源码下载

对应源码直接放这里,不用等 Issues 回复。每个 R2 直链都配了**仓库备份**([source/](source/) 目录,大件拆三卷、拼回方法见 [source/README.txt](source/README.txt))——链接万一失效,仓库里照样拿得到:

- 完整内核源码树(编出 boot.img 的那一棵,基座+21 补丁合流后): [kernel-source-full-tree.tar.gz](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/kernel-source-full-tree.tar.gz) (203M) — SHA-256 `85dc609a256ed41f2e2d3af1acdb30e11b1bf9544bbf89ab410c23ed734cd99d`
- KernelSU-Next v3.2.0 源码(管理器 APK 的对应源码;仓库 GPL-3.0,其中 kernel/ 部分为 GPL-2.0): [ksun-v3.2.0-source.tar.gz](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/ksun-v3.2.0-source.tar.gz) (3.8M)
- susfs4ksu 源码(隐藏引擎补丁上游,GPL-3.0): [susfs4ksu-source.tar.gz](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/susfs4ksu-source.tar.gz) (364K)
- 源码交付清单(哈希与说明): [SOURCE-MANIFEST.txt](SOURCE-MANIFEST.txt)

---

授权询问邮件(2026-12-28 已发送,存证;截图时间 2026-12-28 19:34)

![授权询问邮件(2026-12-28 已发送,存证;截图时间 2026-12-28 19:34)](docs/evidence/2026-12-28-susfs-inquiry-sent.png)
