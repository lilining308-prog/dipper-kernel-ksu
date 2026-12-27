#!/bin/bash
# Mi 8 (dipper) 内核编译脚本 —— 内核级 root 版(基于 lineage-23.2 + KSU/SUSFS)
# 目录结构(相对脚本位置,可移植): <ROOT>/kernel(内核树) <ROOT>/out(产物) <ROOT>/toolchain(编译器)
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
KDIR="$ROOT/kernel"
OUT="$ROOT/out"
export PATH="$ROOT/toolchain/bin:/home/linuxbrew/.linuxbrew/bin:$PATH"
# 署名:内核横幅显示为 lilining308@gmail.com(user@host 两槽拼接)
export KBUILD_BUILD_USER="lilining308"
export KBUILD_BUILD_HOST="gmail.com"

cd "$KDIR"
mkdir -p "$OUT"

echo "== 1) 生成配置(基础 defconfig + 小米 dipper 片段合并) =="
make O="$OUT" ARCH=arm64 vendor/sdm845-perf_defconfig
bash scripts/kconfig/merge_config.sh -m -O "$OUT" "$OUT/.config" \
    arch/arm64/configs/vendor/xiaomi/sdm845-common.config \
    arch/arm64/configs/vendor/xiaomi/dipper.config
make O="$OUT" ARCH=arm64 olddefconfig

echo "== 2) 确认 KSU/SUSFS 配置已开启 =="
grep -E "CONFIG_KSU|CONFIG_SUSFS" "$OUT/.config" | head -10

echo "== 3) 开始编译($(nproc) 核) =="
make O="$OUT" ARCH=arm64 CC=clang LD=ld.lld \
    AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump STRIP=llvm-strip \
    CROSS_COMPILE=aarch64-linux-gnu- \
    -j"$(nproc)" Image.gz-dtb

echo "== 完成: $OUT/arch/arm64/boot/Image.gz-dtb =="
ls -la "$OUT/arch/arm64/boot/Image.gz-dtb"
