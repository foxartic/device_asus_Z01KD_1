#!/bin/bash
#
# Verify the three repositories this device depends on are present and wired
# together, and report which ROM the checked-out vendor/lineage belongs to.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
DEV="$TOP/device/asus/Z01KD_1"
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
note() { printf '%s\n' "$@" >>"$tmp"; }

for d in device/asus/Z01KD_1 vendor/asus/Z01KD_1; do
    [ -d "$TOP/$d" ] || note "missing $d"
done

KSRC=$(sed -n 's/^TARGET_KERNEL_SOURCE := //p' "$DEV/BoardConfig.mk" | head -1)
[ -d "$TOP/${KSRC:-}" ] || note "TARGET_KERNEL_SOURCE=${KSRC:-<unset>} does not exist"

grep -q 'vendor/asus/Z01KD_1/BoardConfigVendor.mk' "$DEV/BoardConfig.mk" \
    || note "BoardConfig.mk does not include the vendor BoardConfigVendor.mk"

# The device product must inherit an existing ROM common config.
prod=$(sed -n 's/.*inherit-product, \(vendor\/[^)]*\.mk\).*/\1/p' "$DEV/lineage_Z01KD_1.mk")
[ -n "$prod" ] || note "lineage_Z01KD_1.mk inherits no vendor common config"
for p in $prod; do
    [ -f "$TOP/$p" ] || note "inherited file missing: $p"
done

# Which ROM is this tree?
if [ -f "$TOP/vendor/lineage/config/common.mk" ]; then
    cr=$(sed -n 's/^CR_VERSION := //p' "$TOP/vendor/lineage/config/common.mk")
    if [ -n "$cr" ]; then
        echo "ROM tree : crDroid $cr (vendor/lineage is the crDroid fork)"
    else
        echo "ROM tree : LineageOS 18.1"
    fi
else
    note "missing vendor/lineage/config/common.mk"
fi

if [ -s "$tmp" ]; then
    sed 's/^/FAIL: /' "$tmp"
    exit 1
fi
echo "OK: device, vendor and kernel are wired together"
