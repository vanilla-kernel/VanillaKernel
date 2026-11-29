[English](README.md) | [العربية](README.ar.md) | [Español](README.es.md) | [中文](README.zh.md) | [Русский](README.ru.md) | [Français](README.fr.md)

![Banner](../kernel/banner.svg)
# Vanilla Kernel - تجربة من دون Magisk

> تمت الترجمة بمساعدة الذكاء الاصطناعي.

مشروع لإضافة **VanillaSU** (تفرع من KernelSU يتضمن **SUSFS**) و**تصحيحات مفيدة** إلى **LineageOS** على OnePlus 9 Pro مع الحفاظ على التجربة الأصلية.

## الميزات

- **الأساس:** Linux 5.4.302، مصدر LineageOS لجهاز OnePlus 9 Pro ‏(`sm8350` / `lahaina`)
- **الروت:** [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - تفرع من KernelSU-Next
- **SUSFS:** تفعيل انتحال mount/kstat/uname وميزات الإخفاء المرتبطة به
- **التغليف:** ملف ZIP قابل للتفليش باستخدام AnyKernel3

## تحذير

يؤدي تثبيت نواة أقدم من الإصدار 2.1.1 إلى تكرار إعادة تشغيل النظام وبيئة الاسترداد بسبب تحديثات المصدر الأصلي.

## الاعتماديات

```bash
sudo apt-get install -y \
	build-essential bc bison flex git \
	libssl-dev libelf-dev libncurses-dev \
	python3 python-is-python3 \
	zip unzip lz4 zstd pahole \
	device-tree-compiler ccache
```

## سلسلة الأدوات

Clang **r416183b**:

```bash
mkdir -p ~/clang
wget "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/b669748458572622ed716407611633c5415da25c/clang-r416183b.tar.gz" \
	-O clang.tar.gz
tar -xf clang.tar.gz -C ~/clang
export PATH="$HOME/clang/bin:$PATH"
```

## البناء

تأكد أولاً من تهيئة الوحدة الفرعية `VanillaSU`:

```bash
git submodule update --init --recursive
```

نفّذ الأوامر التالية من جذر المستودع:

```bash
# Generate configuration (requires a base defconfig):
scripts/build.sh config vendor/lahaina-qgki_defconfig

# Generate with a config fragment (merge):
scripts/build.sh config vendor/lahaina-qgki_defconfig kernel/arch/arm64/configs/vanillaKernel-defconfig

# Build kernel:
scripts/build.sh kernel
```

## التثبيت

ينتج بناء النواة الملف `out/arch/arm64/boot/Image.gz`. يضعه CI في ملف `VanillaKernel-*.zip` قابل للتفليش؛ فلّش ملف ZIP هذا من بيئة استرداد مخصصة.

## شكر وتقدير

- [LineageOS](https://github.com/LineageOS/android_kernel_oneplus_sm8350) - مصدر النواة الأساسي
- [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) - حل الروت الأصلي
- [VanillaSU](https://github.com/vanilla-kernel/VanillaSU) - تفرع KernelSU-Next المستخدم في هذه النواة
- [SUSFS](https://gitlab.com/simonpunk/susfs4ksu) - طبقة نظام الملفات لإخفاء الروت
- [AnyKernel3](https://github.com/osm0sis/AnyKernel3) - التغليف القابل للتفليش

## الترخيص

يُنشر وفق شروط GNU General Public License v2. راجع [COPYING](../kernel/COPYING).
