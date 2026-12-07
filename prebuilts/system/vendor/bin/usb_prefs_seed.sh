#!/vendor/bin/sh
# Seed UsbDeviceManager's screen-unlocked USB functions (mtp,adb) into its
# pinned SharedPreferences file, but only when the user has never chosen a
# default (file missing or key absent). Runs from init.asus.usb.rc at
# post-fs-data, before system_server first reads the prefs. This replaces
# the frameworks/base fallback patch (dropped: USB fixes live in DT only);
# without it, stock A11 seeds debuggable builds to adb-only and ignores
# persist.sys.usb.config. Known DT-only limitation: the stock notification
# title logic compares functions with ==, so the combined mtp,adb state
# still shows the "Charging" title (cosmetic only; gadget works).
pref=/data/system_de/0/UsbDeviceManagerPrefs.xml
if [ ! -f "$pref" ] || ! grep -q 'usb-screen-unlocked-config-0' "$pref" 2>/dev/null; then
    mkdir -p "$(dirname "$pref")"
    printf '%s\n' "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>" "<map>" '    <string name="usb-screen-unlocked-config-0">mtp,adb</string>' "</map>" > "$pref"
    chown system:system "$pref"
    chmod 0644 "$pref"
fi
