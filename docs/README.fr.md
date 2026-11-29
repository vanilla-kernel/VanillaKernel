[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - expérience sans Magisk

> Traduction réalisée avec l'aide de l'IA.

Projet visant à ajouter **VanillaSU** (un fork de KernelSU avec **SUSFS**) et des **correctifs utiles** à **LineageOS** sans perdre son caractère d'origine sur OnePlus 9 Pro.

## Fonctionnalités

- **Base :** Linux 5.4.302, sources LineageOS pour OnePlus 9 Pro (`sm8350` / `lahaina`)
- **Root :** [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - fork de KernelSU-Next
- **SUSFS :** falsification de mount/kstat/uname et fonctionnalités de dissimulation associées activées
- **Empaquetage :** ZIP AnyKernel3 flashable

## Avertissement

L'installation de noyaux antérieurs à la version 2.1.1 provoque une boucle de démarrage du système et du recovery en raison de mises à jour upstream.

## Dépendances

```bash
sudo apt-get install -y \
	build-essential bc bison flex git \
	libssl-dev libelf-dev libncurses-dev \
	python3 python-is-python3 \
	zip unzip lz4 zstd pahole \
	device-tree-compiler ccache
```

## Chaîne d'outils

Clang **r416183b** :

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
	-O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## Compilation

Assurez-vous d'abord que le sous-module `VanillaSU` est initialisé :

```bash
git submodule update --init --recursive
```

Exécutez les commandes suivantes depuis la racine du dépôt :

```bash
# Generate configuration (requires a base defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## Installation

La compilation du noyau produit `out/arch/arm64/boot/Image.gz`. La CI l'empaquette dans un fichier `VanillaKernel-*.zip` flashable ; flashez ce ZIP depuis un recovery personnalisé.

## Crédits

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - sources de base du noyau
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - solution root upstream
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - fork de KernelSU-Next utilisé par ce noyau
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - couche de système de fichiers pour dissimuler le root
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - empaquetage flashable

## Licence

Distribué selon les termes de la GNU General Public License v2. Voir [COPYING](../kernel/COPYING).
