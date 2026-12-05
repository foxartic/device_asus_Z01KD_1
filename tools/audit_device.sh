#!/bin/bash
#
# Structural audit of device/asus/Z01KD_1.
# Exits nonzero if a required file is missing, a product makefile listed in
# AndroidProducts.mk does not exist, a copied config is absent, or the tree
# refers to a common device tree.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
DEV="$TOP/device/asus/Z01KD_1"
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
note() { printf '%s\n' "$@" >>"$tmp"; }

REQUIRED=(
    AndroidProducts.mk BoardConfig.mk device.mk lineage_Z01KD_1.mk
    manifest.xml compatibility_matrix.xml
    rootdir/etc/fstab.qcom rootdir/etc/init.qcom.rc rootdir/etc/ueventd.qcom.rc
    sepolicy/vendor/file_contexts
    configs/audio/audio_policy_configuration.xml
    overlay/frameworks/base/core/res/res/values/config.xml
    overlay/frameworks/base/core/res/res/xml/power_profile.xml
)
for f in "${REQUIRED[@]}"; do
    [ -e "$DEV/$f" ] || note "missing $f"
done

# No separate common device tree, and no reference to one.
[ -e "$TOP/device/asus/common" ] && note "device/asus/common exists"
if grep -rqsE 'asus/common|\.\./common' "$DEV" --include='*.mk' --include='*.xml'; then
    note "tree references a common device tree"
fi

# Every product makefile named in AndroidProducts.mk must exist.
sed -n '/PRODUCT_MAKEFILES/,/^[^ \t]/p' "$DEV/AndroidProducts.mk" \
    | grep -oE '\$\(LOCAL_DIR\)/[A-Za-z0-9_.]+' | sort -u \
    | while read -r rel; do
        f="$DEV/${rel#\$(LOCAL_DIR)/}"
        [ -f "$f" ] || echo "product makefile $rel does not exist" >>"$tmp"
    done

# Every config copied out of the device tree must be present.
grep -ohE '\$\(LOCAL_PATH\)/[^:[:space:]\\]+' "$DEV/device.mk" | sort -u \
    | while read -r src; do
        f="${src/\$(LOCAL_PATH)/$DEV}"
        [ -e "$f" ] || echo "device.mk copies missing ${f#$TOP/}" >>"$tmp"
    done

if [ -s "$tmp" ]; then
    sed 's/^/FAIL: /' "$tmp"
    exit 1
fi
echo "OK: device tree structure complete"
