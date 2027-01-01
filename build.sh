#!/bin/bash
# dipper-kernel-ksu 构建脚本(GPL-2.0)
# 用法:在基座检出并打完 patches/*.patch 后运行 bash build.sh
set -e
cd "$(dirname "$0")"

# 工具链:clang r563880c + ld.lld(按你的路径调整 TOOLCHAIN)
TOOLCHAIN="${TOOLCHAIN:-$HOME/toolchain}"
export PATH="$TOOLCHAIN/bin:$PATH"

# 1. 套配置(本仓库的内核配置覆盖层)
scripts/kconfig/merge_config.sh -m .config kernel-config.cfg
make ARCH=arm64 olddefconfig

# 2. 构建(Image.gz + 设备树)
make ARCH=arm64 LLVM_IAS=1 CC=clang LD=ld.lld \
     AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy \
     CROSS_COMPILE=aarch64-linux-gnu- -j"$(nproc)" Image.gz

# 3. 打包 boot.img:使用实测封装盒(小米 boot 头 + 内核段 + ramdisk),
#    流程 = 只换内核段 + 改头 kernel_size,ramdisk 原样。
#    封装工具与模板见项目 Wiki(不在仓库内,含专有 ramdisk 不分发)。
echo "✅ 内核产出: arch/arm64/boot/Image.gz"
