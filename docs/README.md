[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - Magiskless experience

Project to add **VanillaSU** (a KernelSU fork with **SUSFS**) and **useful patches** to **LineageOS** without losing vanilla for OnePlus 9 Pro

## Features

- **Base:** Linux 5.4.302, LineageOS source for OnePlus 9 Pro (`sm8350` / `lahaina`)
- **Root:** [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - a KernelSU-Next fork
- **SUSFS:** mount/kstat/uname spoofing and related hiding features enabled
- **Packaging:** flashable AnyKernel3 zip

## Warning
Installing kernels older than 2.1.1 causes bootloop in the system and recovery due to upstream updates

## Dependencies

```bash
sudo apt-get install -y \
    build-essential bc bison flex git \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    zip unzip lz4 zstd pahole \
    device-tree-compiler ccache
```

## Toolchain

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
    -O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Building

Make sure the `VanillaSU` submodule is checked out first:

```bash
git submodule update --init --recursive
```

Run the following commands from the repository root:

```bash
# Generate configuration (requires base defconfig, e.g. vendor/lahaina-qgki_defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Or generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Installation

The kernel build produces `out/arch/arm64/boot/Image.gz`. CI packages it into a flashable `VanillaKernel-*.zip`; flash that ZIP from a custom recovery.

## Credits

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - base kernel source
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - upstream root solution
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - KernelSU-Next fork used by this kernel
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - root-hiding filesystem layer
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - flashable packaging

## License

Released under the terms of the GNU General Public License v2. See [COPYING](../kernel/COPYING).
