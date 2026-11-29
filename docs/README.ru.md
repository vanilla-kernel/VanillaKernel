[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - работа без Magisk

> Перевод выполнен при помощи ИИ.

Проект добавляет **VanillaSU** (форк KernelSU с **SUSFS**) и **полезные патчи** в **LineageOS** для OnePlus 9 Pro, сохраняя его исходный характер.

## Возможности

- **Основа:** Linux 5.4.302, исходный код LineageOS для OnePlus 9 Pro (`sm8350` / `lahaina`)
- **Root:** [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - форк KernelSU-Next
- **SUSFS:** включены подмена mount/kstat/uname и связанные функции сокрытия
- **Упаковка:** прошиваемый ZIP AnyKernel3

## Предупреждение

Установка ядер старше версии 2.1.1 приводит к циклической перезагрузке системы и recovery из-за обновлений upstream.

## Зависимости

```bash
sudo apt-get install -y \
	build-essential bc bison flex git \
	libssl-dev libelf-dev libncurses-dev \
	python3 python-is-python3 \
	zip unzip lz4 zstd pahole \
	device-tree-compiler ccache
```

## Набор инструментов

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
	-O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Сборка

Сначала убедитесь, что подмодуль `VanillaSU` инициализирован:

```bash
git submodule update --init --recursive
```

Выполните следующие команды из корня репозитория:

```bash
# Generate configuration (requires a base defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Установка

Сборка ядра создаёт `out/arch/arm64/boot/Image.gz`. CI упаковывает его в прошиваемый `VanillaKernel-*.zip`; прошейте этот ZIP через кастомное recovery.

## Благодарности

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - исходный код базового ядра
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - upstream-решение для root
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - форк KernelSU-Next, используемый этим ядром
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - слой файловой системы для сокрытия root
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - упаковка для прошивки

## Лицензия

Распространяется на условиях GNU General Public License v2. См. [COPYING](../kernel/COPYING).
