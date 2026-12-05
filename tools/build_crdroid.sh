#!/bin/bash
#
# Build crDroid 11 for Z01KD_1. Requires a vendor/lineage that defines
# CR_VERSION, i.e. the crDroid fork.
#
#   build_crdroid.sh [-j N]

# No `set -u` here: build/envsetup.sh reads variables it never sets.
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
cd "$TOP" || exit 1

VENDOR_MK=vendor/lineage/config/common.mk
if ! grep -q '^CR_VERSION := ' "$VENDOR_MK" 2>/dev/null; then
    echo "error: $VENDOR_MK has no CR_VERSION; this is not a crDroid tree." >&2
    echo "       sync the crDroid 11.0 manifest to build crDroid here." >&2
    exit 1
fi
echo "crDroid $(sed -n 's/^CR_VERSION := //p' "$VENDOR_MK")"

JOBS=$(nproc)
[ "${1:-}" = "-j" ] && [ -n "${2:-}" ] && JOBS=$2

source build/envsetup.sh >/dev/null || exit 1
lunch lineage_Z01KD_1-userdebug >/dev/null || exit 1
# Host e2fsprogs 1.45 cannot read a host mke2fs.conf that lists orphan_file.
[ -f "$TOP/mke2fs.conf" ] && export MKE2FS_CONFIG="$TOP/mke2fs.conf"
export METALAVA_HEAP_SIZE=4g

echo "building lineage_Z01KD_1-userdebug with -j$JOBS"
m -j"$JOBS" bacon
