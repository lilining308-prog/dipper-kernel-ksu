# dipper-kernel-ksu

小米 8(dipper)在 Halcyon 17 上用的自编译内核,内置 KernelSU-Next v3.2.0(root)和 SUSFS v2.1.0(隐藏)。内核版本 4.19.325,非 GKI。

Mi 8 (dipper) kernel for Halcyon 17, with KernelSU-Next and SUSFS built in.

## 下载

一键安装包(预发布,未经实测):

[MI8-dipper-Halcyon17-Root-OTA.zip](https://pub-bd4fbb3354d94641a12a64c6da40c6a5.r2.dev/MI8-dipper-Halcyon17-Root-OTA.zip) ,2.36G。里面是完整系统加 root,刷完开机装个管理器就完事。注意几点:

- 只能用 TWRP 或 OrangeFox 刷,官方 recovery 会拒收(包改过,没有官方签名)
- 只适用于 Halcyon 17.0,内核是 4.19 的,不是 4.9
- 刷之前手机固件得是 Android 10 的 MIUI 底包,不然脚本会拦住不让刷
- 刷之前把原厂 boot.img 备份好
- SHA-256: `e3397c45535915b4c35854210987a7bc53ba3a18884d20d15800b8239a3337ee`

分步刷的话需要三样东西:

1. ROM,去 [Halcyon 官方构建站](https://get.hlcyn.org/builds/dipper) 拿,[这里也可以直接下](https://get.hlcyn.org/api/download/beta/calla/dipper/gms/20261219-1028/ota-halcyon_dipper-17.0-20261219-1028-Beta-GMS-signed.zip)
2. 内核,[Releases](../../releases) 里的 `MI8-root-kernel-boot.img`,SHA-256 `cf4ec8e84bffe25f8b68450298740f75593db7f6c76bf48229657d06e781d6d9`
3. 管理器,[KernelSU_Next_v3.2.0_33129-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.2.0/KernelSU_Next_v3.2.0_33129-release.apk)。版本必须是 v3.2.0,跟内核配对,换了别的会提示 Kernel update required。这个 APK 是上游的,GPL-3.0,本仓库不分发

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

## 实测

Release 里的 boot.img 刷过真机,开机和 root 都正常,下面这张是当时管理器的截图。(截图里的 "Kernel update required" 是当时管理器版本装错了,如果你装的是对应版本的管理器,就不会有这个报错。)

![KernelSU-Next 管理器,显示工作中](manager-working.png)

## 许可

原创的文档和脚本是 GPL-2.0,见 LICENSE。补丁里来自 KernelSU-Next 和 SUSFS 的代码保留上游的 GPL-3.0,不做降级声明,细节在 [THIRD_PARTY.md](THIRD_PARTY.md)。

二进制的对应源码就是上面的基座提交加补丁加 build.sh。按 GPL-2.0 §3(b),从最近一次发布起三年内,通过本仓库 Issues 可以免费索取完整源码,只收实际传递成本。

本镜像仅供学习研究,刷机变砖自负。
