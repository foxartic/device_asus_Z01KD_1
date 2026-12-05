#!/bin/bash
#
# Build LineageOS 18.1 for Z01KD_1. The same device and vendor trees are used;
# the ROM comes from the manifest, so this requires the LineageOS 18.1
# vendor/lineage (the one without CR_VERSION).
#
#   build_lineage.sh [-j N]

# No `set -u` here: build/envsetup.sh reads variables it never sets.
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
cd "$TOP" || exit 1

VENDOR_MK=vendor/lineage/config/common.mk
if grep -q '^CR_VERSION := ' "$VENDOR_MK" 2>/dev/null; then
    echo "error: $VENDOR_MK is the crDroid fork (CR_VERSION present)." >&2
    echo "       This tree builds crDroid; sync the LineageOS 18.1 manifest" >&2
    echo "       into a separate tree to build LineageOS with the same device sources." >&2
    exit 1
fi

JOBS=$(nproc)
[ "${1:-}" = "-j" ] && [ -n "${2:-}" ] && JOBS=$2

source build/envsetup.sh >/dev/null || exit 1
lunch lineage_Z01KD_1-userdebug >/dev/null || exit 1
export METALAVA_HEAP_SIZE=4g

echo "building lineage_Z01KD_1-userdebug with -j$JOBS"
m -j"$JOBS" bacon
