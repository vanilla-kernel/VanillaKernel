[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - 无需 Magisk 的体验

> 翻译由人工智能协助完成。

为 **LineageOS** 添加 **KernelSU** 和**实用补丁**的项目

## 功能特性

- **基础：** LineageOS 内核与 Linux 5.4.302
- **Root：** 支持多管理器的 KernelSU Next（**请使用 KernelSU Manager**！）
- **隐藏**：SUSFS 和 ZeroMount

## 依赖项

```bash
sudo apt-get install -y \
    build-essential bc bison flex git \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    zip unzip lz4 zstd pahole \
    device-tree-compiler ccache
```

## 工具链

Clang **r416183b**：

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
    -O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## 构建

请先确保已检出 `VanillaSU` 子模块：

```bash
git submodule update --init --recursive
```

在仓库根目录下运行以下命令：

```bash
# Generate configuration (requires base defconfig, e.g. vendor/lahaina-qgki_defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Or generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## 安装

内核构建会生成 `out/arch/arm64/boot/Image.gz`。CI 会将其打包为可刷写的 `VanillaKernel-*.zip`；请在第三方 Recovery 中刷入该 ZIP。

## 致谢

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - 基础内核源码
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - 上游 root 方案
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - 本内核使用的 KernelSU-Next 分支
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - 用于隐藏 root 的文件系统层
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - 可刷写包的打包工具

## 许可证

依据 GNU General Public License v2 的条款发布。参见 [COPYING](../kernel/COPYING)。
