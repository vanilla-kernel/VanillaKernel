#!/bin/bash

set -euo pipefail

ROOT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
KERNEL_DIR="$ROOT_DIR/kernel"
OUT_DIR="$ROOT_DIR/out"
DEFCONFIG="vanillaKernel-defconfig"
LOG_FILE="$ROOT_DIR/build.log"
THREADS=$(nproc --all)

MAIN_BRANCH="main"
RAW_BRANCH=${GITHUB_REF_NAME:-$(git -C "$ROOT_DIR" branch --show-current || true)}
COMMIT=$(git -C "$ROOT_DIR" rev-parse --short HEAD || echo "unknown")

if [ -z "$RAW_BRANCH" ]; then
	HEAD_SHA=$(git -C "$ROOT_DIR" rev-parse -q --verify HEAD || true)
	MAIN_SHA=$(git -C "$ROOT_DIR" rev-parse -q --verify "$MAIN_BRANCH" || true)
	if [ -n "$HEAD_SHA" ] && [ "$HEAD_SHA" = "$MAIN_SHA" ]; then
		RAW_BRANCH="$MAIN_BRANCH"
	fi
fi

if command -v ccache >/dev/null 2>&1; then
	CC_WRAPPER="ccache "
else
	CC_WRAPPER=""
fi

case "$RAW_BRANCH" in
	"$MAIN_BRANCH") BRANCH="stable" ;;
	*)              BRANCH="unstable" ;;
esac

MAKE_FLAGS=(
	O="$OUT_DIR"
	ARCH=arm64
	LLVM=1
	LLVM_IAS=1
	CC="${CC_WRAPPER}clang"
	LD=ld.lld
	AR=llvm-ar
	NM=llvm-nm
	OBJCOPY=llvm-objcopy
	OBJDUMP=llvm-objdump
	STRIP=llvm-strip
	CLANG_TRIPLE=aarch64-linux-gnu-
	LOCALVERSION="-${BRANCH}-${COMMIT}"
)

usage() {
	echo "Usage: $0 <config [base_defconfig] [extra1.config ...] | kernel>"
	exit 1
}

if [ $# -eq 0 ]; then
	usage
fi

mkdir -p "$OUT_DIR"
cd "$KERNEL_DIR"

case "$1" in
	config)
		shift
		if [ $# -gt 0 ]; then
			BASE_CONFIG="$1"
			shift
		else
			BASE_CONFIG="$DEFCONFIG"
		fi

		EXTRA_CONFIGS=()
		for config in "$@"; do
			if [[ "$config" = /* ]]; then
				EXTRA_CONFIGS+=("$config")
			else
				EXTRA_CONFIGS+=("$ROOT_DIR/$config")
			fi
		done

		if [ ! -f "arch/arm64/configs/$BASE_CONFIG" ]; then
			echo "Error: Base config arch/arm64/configs/$BASE_CONFIG not found!"
			exit 1
		fi

		if [ ${#EXTRA_CONFIGS[@]} -eq 0 ]; then
			echo "Setting up single config: $BASE_CONFIG"
			make "${MAKE_FLAGS[@]}" "$BASE_CONFIG"
		else
			echo "Merging configs: $BASE_CONFIG + ${EXTRA_CONFIGS[*]}"
			env "${MAKE_FLAGS[@]}" ./scripts/kconfig/merge_config.sh -O "$OUT_DIR" "arch/arm64/configs/$BASE_CONFIG" "${EXTRA_CONFIGS[@]}"
		fi
		;;

	kernel)
		if [ ! -f "$OUT_DIR/.config" ]; then
			make "${MAKE_FLAGS[@]}" "$DEFCONFIG"
		fi

		echo "Build started using $THREADS threads"
		START=$(date +%s)

		if make "${MAKE_FLAGS[@]}" -j"$THREADS" Image.gz 2>&1 | tee "$LOG_FILE"; then
			DIFF=$(( $(date +%s) - START ))
			echo "Done! Took $((DIFF / 60))m $((DIFF % 60))s"
		else
			echo "Build failed, check $LOG_FILE"
			exit 1
		fi
		;;

	*)
		usage
		;;
esac
