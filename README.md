# dipper-kernel-ksu(小米 8 内核级 root 补丁集)

**中文** | [English](README.en.md)

面向小米 8(dipper / sdm845)的内核级 root 方案:**KernelSU-Next v3.2.0 + 调优配置 + Boeffla 唤醒锁管控**,配套可直接刷入的 boot 镜像(Release 页)。

- **用途定位**:个人自用 / 学习研究与测试
- **许可口径**:全部分发组件为 GPL-2.0 系(详见 [合规声明](COMPLIANCE.md) 与 [第三方归属](THIRD_PARTY.md))

## 组件清单

| 组件 | 许可 | 说明 |
|---|---|---|
| 内核补丁集(11 张) | GPL-2.0 | 本仓库 `patches/` |
| KernelSU-Next v3.2.0(内核侧) | GPL-2.0 | 补丁 0001~0004、0010 |
| Boeffla 唤醒锁管控 | GPL-2.0 | 补丁 0011,移植自 andip71 v1.1.0 |
| 内核构建配置 | GPL-2.0 | `kernel-config.cfg` |
| boot 镜像(Release) | GPL-2.0 | 由上述源码编译产出 |

> KernelSU-Next **管理器 APK 为 GPL-3.0,独立分发**:本仓库与 Release 不含 APK,请到[上游发布页](https://github.com/KernelSU-Next/KernelSU-Next/releases)获取,其源码见上游仓库。

## 复现步骤

1. **检出基座**:[BayerischeMotorenWerke/android_kernel_xiaomi_sdm845](https://github.com/BayerischeMotorenWerke/android_kernel_xiaomi_sdm845) 的 `lineage-23.2` 分支,精确到提交 `2b66b1447c467c764a62fb555ad73f460d03d4a2`。

2. **打补丁**(按序):
   ```sh
   git am patches/*.patch
   ```

3. **套配置**:
   ```sh
   scripts/kconfig/merge_config.sh -m .config kernel-config.cfg
   make olddefconfig
   ```

4. **构建**(工具链:clang r563880c + ld.lld):
   ```sh
   bash build.sh
   ```

5. **打包 boot.img**:采用实测封装盒(小米 boot 头 + 内核段 + ramdisk),工具与流程见 `build.sh` 内注释。

## 源码要约(§3(b))

如你需要本分发物的完整对应源码(含基座精确提交与全部补丁),可通过本仓库 Issues 联系,三年内免费提供电子版。

## 声明

- 不含小米/高通等厂商的专有固件与分区;完整系统请到 [Halcyon 官方构建站](https://get.hlcyn.org/builds/dipper) 获取。
- 历史版本(v1.x)曾含 GPL-3.0 组件(SUSFS 系列),现已全部移除;现行版本(v2.x 起)分发组件均为 GPL-2.0 系。历史版本标签保留原样,以存档当时状态。

[合规声明](COMPLIANCE.md) · [第三方归属](THIRD_PARTY.md) · [LICENSE](LICENSE)
