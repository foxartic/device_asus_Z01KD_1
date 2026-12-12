#
# Device-specific OTA extensions for ASUS Z01KD_1 (SDM660, non-A/B).
#
# BCB loop fix (installer side): this device's bootloader does not clear
# the BCB command after consuming it, and recovery install/reboot flows
# leave "boot-recovery" armed in misc, so the first reboot after
# flashing a ROM lands back in recovery. Clear only the 32-byte BCB
# command field at the end of install: block-device check first,
# bs=32 count=1 conv=notrunc (never erases the partition), and always
# exit 0 so the install can never abort over this. The complementary
# permanent fix is the on-init bcb_clear service in the recovery
# device tree (twrp_Z01KD_1), which covers Android-initiated
# reboot-to-recovery entries.
#

def FullOTA_InstallEnd(info):
  info.script.AppendExtra(
      'ui_print("Clearing stale BCB command (if present)...");\n'
      'run_program("/system/bin/sh", "-c", "test -b '
      '/dev/block/bootdevice/by-name/misc && dd if=/dev/zero '
      'of=/dev/block/bootdevice/by-name/misc bs=32 count=1 '
      'conv=notrunc; exit 0");\n')


def IncrementalOTA_InstallEnd(info):
  FullOTA_InstallEnd(info)
