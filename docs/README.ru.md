[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - работа без Magisk

> Перевод выполнен при помощи ИИ.

Проект, который добавляет **KernelSU** и **полезные патчи** в **LineageOS**

## Возможности

- **Основа:** ядро LineageOS и Linux 5.4.302
- **Root:** KernelSU Next с поддержкой нескольких менеджеров ( **используйте KernelSU Manager**! )
- **Скрытие**: SUSFS и ZeroMount

## Зависимости

```bash
sudo apt-get install -y \
    build-essential bc bison flex git \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    zip unzip lz4 zstd pahole \
    device-tree-compiler ccache
```

## Инструменты сборки

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
    -O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Сборка

Сначала убедитесь, что подмодуль `VanillaSU` загружен:

```bash
git submodule update --init --recursive
```

Выполните следующие команды из корня репозитория:

```bash
# Generate configuration (requires base defconfig, e.g. vendor/lahaina-qgki_defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Or generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Установка

В результате сборки ядра создаётся `out/arch/arm64/boot/Image.gz`. CI упаковывает его в прошиваемый архив `VanillaKernel-*.zip`; прошейте этот ZIP через кастомное recovery.

## Благодарности

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - исходный код базового ядра
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - оригинальное root-решение
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - форк KernelSU-Next, используемый в этом ядре
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - слой файловой системы для скрытия root
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - упаковка в прошиваемый архив

## Лицензия

Распространяется на условиях GNU General Public License v2. См. [COPYING](../kernel/COPYING).
