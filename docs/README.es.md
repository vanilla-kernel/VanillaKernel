[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - experiencia sin Magisk

> Traducción realizada con ayuda de IA.

Proyecto para añadir **VanillaSU** (un fork de KernelSU con **SUSFS**) y **parches útiles** a **LineageOS** sin perder la experiencia original en OnePlus 9 Pro.

## Características

- **Base:** Linux 5.4.302, código fuente de LineageOS para OnePlus 9 Pro (`sm8350` / `lahaina`)
- **Root:** [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - fork de KernelSU-Next
- **SUSFS:** suplantación de mount/kstat/uname y funciones de ocultación relacionadas habilitadas
- **Empaquetado:** ZIP instalable de AnyKernel3

## Advertencia

Instalar kernels anteriores a la versión 2.1.1 provoca un bucle de arranque en el sistema y en recovery debido a actualizaciones upstream.

## Dependencias

```bash
sudo apt-get install -y \
	build-essential bc bison flex git \
	libssl-dev libelf-dev libncurses-dev \
	python3 python-is-python3 \
	zip unzip lz4 zstd pahole \
	device-tree-compiler ccache
```

## Cadena de herramientas

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
	-O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Compilación

Primero asegúrate de inicializar el submódulo `VanillaSU`:

```bash
git submodule update --init --recursive
```

Ejecuta los siguientes comandos desde la raíz del repositorio:

```bash
# Generate configuration (requires a base defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Instalación

La compilación del kernel produce `out/arch/arm64/boot/Image.gz`. CI lo empaqueta en un archivo `VanillaKernel-*.zip` instalable; instala ese ZIP desde un recovery personalizado.

## Créditos

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - código fuente base del kernel
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - solución root upstream
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - fork de KernelSU-Next utilizado por este kernel
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - capa de sistema de archivos para ocultar root
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - empaquetado instalable

## Licencia

Publicado bajo los términos de la GNU General Public License v2. Consulta [COPYING](../kernel/COPYING).
