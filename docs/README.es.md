[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - experiencia sin Magisk

> Traducción realizada con ayuda de IA.

Proyecto para añadir **KernelSU** y **parches útiles** a **LineageOS**

## Características

- **Base:** kernel de LineageOS y Linux 5.4.302
- **Root:** KernelSU Next con compatibilidad con varios gestores ( **¡Usa KernelSU Manager**! )
- **Ocultación**: SUSFS y ZeroMount

## Dependencias

```bash
sudo apt-get install -y \
    build-essential bc bison flex git \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    zip unzip lz4 zstd pahole \
    device-tree-compiler ccache
```

## Herramientas de compilación

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
    -O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Compilación

Primero, asegúrate de haber descargado el submódulo `VanillaSU`:

```bash
git submodule update --init --recursive
```

Ejecuta los siguientes comandos desde la raíz del repositorio:

```bash
# Generate configuration (requires base defconfig, e.g. vendor/lahaina-qgki_defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Or generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Instalación

La compilación del kernel genera `out/arch/arm64/boot/Image.gz`. CI lo empaqueta en un `VanillaKernel-*.zip` flasheable; flashea ese ZIP desde un recovery personalizado.

## Créditos

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - código fuente del kernel base
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - solución root original
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - fork de KernelSU-Next que usa este kernel
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - capa del sistema de archivos para ocultar el root
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - empaquetado flasheable

## Licencia

Publicado bajo los términos de la GNU General Public License v2. Consulta [COPYING](../kernel/COPYING).
