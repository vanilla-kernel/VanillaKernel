[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - une expérience sans Magisk

> Traduction réalisée avec l'aide de l'IA.

Projet visant à ajouter **KernelSU** et des **correctifs utiles** à **LineageOS**

## Fonctionnalités

- **Base :** noyau LineageOS et Linux 5.4.302
- **Root :** KernelSU Next avec prise en charge de plusieurs gestionnaires ( **utilisez KernelSU Manager** ! )
- **Dissimulation** : SUSFS et ZeroMount

## Dépendances

```bash
sudo apt-get install -y \
    build-essential bc bison flex git \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    zip unzip lz4 zstd pahole \
    device-tree-compiler ccache
```

## Chaîne de compilation

Clang **r416183b** :

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
    -O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Compilation

Vérifiez d'abord que le sous-module `VanillaSU` est bien récupéré :

```bash
git submodule update --init --recursive
```

Exécutez les commandes suivantes depuis la racine du dépôt :

```bash
# Generate configuration (requires base defconfig, e.g. vendor/lahaina-qgki_defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Or generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Installation

La compilation du noyau produit `out/arch/arm64/boot/Image.gz`. La CI l'intègre dans une archive flashable `VanillaKernel-*.zip` ; flashez ce ZIP depuis un recovery personnalisé.

## Remerciements

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - code source du noyau de base
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - solution root d'origine
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - fork de KernelSU-Next utilisé par ce noyau
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - couche du système de fichiers pour masquer le root
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - empaquetage flashable

## Licence

Distribué selon les termes de la GNU General Public License v2. Voir [COPYING](../kernel/COPYING).
