#!/bin/bash
#
# Compile every DTB the defconfig appends, using the kernel tree's own build
# system in a scratch out dir, so the ROM build's kernel objects are untouched.
#
#   validate_dts.sh [out-dir]
#
# Exits nonzero if a DTS is missing or a DTB fails to compile.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
DEV="$TOP/device/asus/Z01KD_1"

KSRC=$(sed -n 's/^TARGET_KERNEL_SOURCE := //p' "$DEV/BoardConfig.mk" | head -1)
KCFG=$(sed -n 's/^TARGET_KERNEL_CONFIG := //p' "$DEV/BoardConfig.mk" | head -1)
K="$TOP/${KSRC:-kernel/asus/Z01KD_1}"
DEFCONFIG="$K/arch/arm64/configs/${KCFG:-ze554kl-user-sdm660-perf_defconfig}"
O="${1:-$TOP/out/dts-validate}"
CROSS="$TOP/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-android-"

[ -d "$K" ] || { echo "FAIL: kernel source ${KSRC} missing" >&2; exit 1; }
[ -f "$DEFCONFIG" ] || { echo "FAIL: defconfig ${KCFG} missing" >&2; exit 1; }
[ -x "${CROSS}gcc" ] || { echo "FAIL: cross compiler ${CROSS}gcc missing" >&2; exit 1; }

names=$(sed -n 's/^CONFIG_BUILD_ARM64_APPENDED_DTB_IMAGE_NAMES="\(.*\)"$/\1/p' "$DEFCONFIG")
[ -n "$names" ] || { echo "FAIL: defconfig appends no DTB" >&2; exit 1; }

for n in $names; do
    [ -f "$K/arch/arm64/boot/dts/${n}.dts" ] \
        || { echo "FAIL: missing source arch/arm64/boot/dts/${n}.dts" >&2; exit 1; }
done

# The kernel's CC is scripts/gcc-wrapper.py, which is python2-only; the tree
# ships python2 under prebuilts, and host tools are built with the prebuilt clang.
PY="$TOP/prebuilts/python/linux-x86/2.7.5/bin"
CLANG="$TOP/prebuilts/clang/host/linux-x86/clang-r383902b/bin"
[ -x "$PY/python2" ] || { echo "FAIL: $PY/python2 missing" >&2; exit 1; }
[ -x "$CLANG/clang" ] || { echo "FAIL: $CLANG/clang missing" >&2; exit 1; }
export PATH="$PY:$PATH"

MAKE_ARGS=(-s -C "$K" O="$O" ARCH=arm64 CROSS_COMPILE="$CROSS"
           HOSTCC="$CLANG/clang" HOSTCXX="$CLANG/clang++"
           CPATH="/usr/include:/usr/include/x86_64-linux-gnu")

mkdir -p "$O"
if [ ! -f "$O/.config" ]; then
    echo "configuring from $KCFG"
    make "${MAKE_ARGS[@]}" "$KCFG" >/dev/null || exit 1
fi

echo "building $(wc -w <<<"$names") DTBs"
make "${MAKE_ARGS[@]}" dtbs || exit 1

rc=0
for n in $names; do
    f="$O/arch/arm64/boot/dts/${n}.dtb"
    if [ -f "$f" ]; then
        printf 'OK   %-32s %s bytes\n' "${n}.dtb" "$(stat -c %s "$f")"
    else
        echo "FAIL: ${n}.dtb was not produced"
        rc=1
    fi
done
exit $rc
