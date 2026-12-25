[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - تجربة بدون Magisk

> تمت الترجمة بمساعدة الذكاء الاصطناعي.

مشروع لإضافة **KernelSU** و**رقع مفيدة** إلى **LineageOS**

## الميزات

- **الأساس:** نواة LineageOS و Linux 5.4.302
- **صلاحيات الروت:** KernelSU Next مع دعم تعدد تطبيقات الإدارة ( **استخدم KernelSU Manager**! )
- **الإخفاء**: SUSFS و ZeroMount

## المتطلبات

```bash
sudo apt-get install -y \
    build-essential bc bison flex git \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    zip unzip lz4 zstd pahole \
    device-tree-compiler ccache
```

## أدوات البناء

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
    -O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## البناء

تأكد أولاً من جلب الوحدة الفرعية `VanillaSU`:

```bash
git submodule update --init --recursive
```

نفّذ الأوامر التالية من جذر المستودع:

```bash
# Generate configuration (requires base defconfig, e.g. vendor/lahaina-qgki_defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Or generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## التثبيت

ينتج عن بناء النواة الملف `out/arch/arm64/boot/Image.gz`. يقوم نظام CI بتحزيمه في ملف `VanillaKernel-*.zip` قابل للتفليش؛ قم بتفليش ملف ZIP هذا من خلال ريكفري مخصص.

## شكر وتقدير

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - الشيفرة المصدرية للنواة الأساسية
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - حل الروت الأصلي
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - نسخة متفرعة من KernelSU-Next تستخدمها هذه النواة
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - طبقة في نظام الملفات لإخفاء الروت
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - التحزيم القابل للتفليش

## الترخيص

صدر وفق شروط GNU General Public License v2. راجع [COPYING](../kernel/COPYING).
