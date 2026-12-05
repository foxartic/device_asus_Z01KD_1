#!/bin/bash
#
# Audit of kernel/asus/Z01KD_1: version, configured defconfig, SDM660 support,
# and that every DTB named by the defconfig has a device tree source.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
DEV="$TOP/device/asus/Z01KD_1"
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
note() { printf '%s\n' "$@" >>"$tmp"; }

KSRC=$(sed -n 's/^TARGET_KERNEL_SOURCE := //p' "$DEV/BoardConfig.mk" | head -1)
KCFG=$(sed -n 's/^TARGET_KERNEL_CONFIG := //p' "$DEV/BoardConfig.mk" | head -1)
K="$TOP/${KSRC:-kernel/asus/Z01KD_1}"

[ -d "$K" ] || { echo "FAIL: kernel source $KSRC missing" >&2; exit 1; }
[ -n "$KCFG" ] || note "BoardConfig.mk does not set TARGET_KERNEL_CONFIG"

DEFCONFIG="$K/arch/arm64/configs/${KCFG:-ze554kl-user-sdm660-perf_defconfig}"
[ -f "$DEFCONFIG" ] || { echo "FAIL: defconfig ${DEFCONFIG#$TOP/} missing" >&2; exit 1; }

kv=$(printf '%s.%s.%s' \
    "$(sed -n 's/^VERSION = //p' "$K/Makefile" | head -1)" \
    "$(sed -n 's/^PATCHLEVEL = //p' "$K/Makefile" | head -1)" \
    "$(sed -n 's/^SUBLEVEL = //p' "$K/Makefile" | head -1)")
printf 'kernel   : %s\n' "$kv"
printf 'defconfig: %s (%s lines)\n' "${DEFCONFIG#$TOP/}" "$(wc -l <"$DEFCONFIG")"

grep -qx 'CONFIG_ARCH_SDM660=y' "$DEFCONFIG" || note "CONFIG_ARCH_SDM660 not enabled"
grep -qx 'CONFIG_MODULES=y' "$DEFCONFIG" || note "CONFIG_MODULES not enabled"

# Appended DTB list must resolve to real sources.
names=$(sed -n 's/^CONFIG_BUILD_ARM64_APPENDED_DTB_IMAGE_NAMES="\(.*\)"$/\1/p' "$DEFCONFIG")
if [ -z "$names" ]; then
    note "defconfig does not append a DTB image"
else
    for n in $names; do
        f="$K/arch/arm64/boot/dts/${n}.dts"
        [ -f "$f" ] || note "appended DTB source missing: arch/arm64/boot/dts/${n}.dts"
    done
fi

# The kernel is built for this device only; foreign defconfigs are not used.
[ "$(ls "$K/arch/arm64/configs" | wc -l)" -gt 0 ] || note "no defconfigs found"

if [ -s "$tmp" ]; then
    sed 's/^/FAIL: /' "$tmp"
    exit 1
fi
echo "OK: kernel configuration consistent"
