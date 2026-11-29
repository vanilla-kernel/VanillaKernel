[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - 无需 Magisk 的体验

> 翻译由人工智能协助完成。

本项目为 OnePlus 9 Pro 的 **LineageOS** 加入 **VanillaSU**（带有 **SUSFS** 的 KernelSU 分支）和**实用补丁**，同时保留原生体验。

## 功能

- **基础：** Linux 5.4.302，适用于 OnePlus 9 Pro 的 LineageOS 源码（`sm8350` / `lahaina`）
- **Root：** [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - KernelSU-Next 的分支
- **SUSFS：** 已启用 mount/kstat/uname 伪装及相关隐藏功能
- **打包：** 可刷入的 AnyKernel3 ZIP

## 警告

由于上游更新，安装早于 2.1.1 的内核会导致系统和 recovery 循环启动。

## 依赖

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

首先确保已初始化 `VanillaSU` 子模块：

```bash
git submodule update --init --recursive
```

在仓库根目录运行以下命令：

```bash
# Generate configuration (requires a base defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## 安装

内核构建会生成 `out/arch/arm64/boot/Image.gz`。CI 将其打包成可刷入的 `VanillaKernel-*.zip`；通过自定义 recovery 刷入该 ZIP。

## 致谢

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - 基础内核源码
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - 上游 root 方案
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - 本内核使用的 KernelSU-Next 分支
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - 隐藏 root 的文件系统层
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - 可刷入的打包方案

## 许可证

依据 GNU General Public License v2 的条款发布。参见 [COPYING](../kernel/COPYING)。
