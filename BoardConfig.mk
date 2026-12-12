#
# Copyright (C) 2017-2020 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH := device/asus/Z01KD_1

BUILD_BROKEN_DUP_RULES := true
ALLOW_MISSING_DEPENDENCIES := true


# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_USES_64_BIT_BINDER := true

# HWC2: SurfaceFlinger must use the composer@2.1 binder service.
# The HWC1 fallback path dlopens hwcomposer.sdm660.so directly and
# double-inits the SDM core against the running composer service (SIGSEGV).
TARGET_USES_HWC2 := true

# Assert
TARGET_OTA_ASSERT_DEVICE := ASUS_Z01KD_1,Z01K,Z01KD_1,Z01KD,ASUS_Z01KDA,ZE554KL
# Device-specific releasetools (releasetools.py in this directory):
# FullOTA_InstallEnd clears the stale BCB command at end of install
# (bootloader never clears it -> post-flash reboot loops to recovery).
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)

# Bootloader
TARGET_NO_BOOTLOADER := true
TARGET_BOOTLOADER_BOARD_NAME := sdm660

# Platform
TARGET_BOARD_PLATFORM := sdm660
TARGET_BOARD_PLATFORM_GPU := qcom-adreno512

# Kernel
# No androidboot.selinux token: init falls back to enforcing (verified
# booting enforcing in SELinux phase 4, after phases 1-3 policy work).
# androidboot.selinux=permissive was load-bearing until then.
# log_buf_len=16M: the WCNSS bring-up messages print in the first two seconds and
# the 256 KiB default ring is overwritten before adb comes up.
# quiet, without earlycon or user_debug: with a console=ttyMSM0 the kernel writes every
# printk synchronously to a 115200 UART, and the measured boot window emits 1.39 MB,
# about 120 s of serial time. quiet only silences the console, the 16M ring buffer
# still holds the records for dmesg over adb.
BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200,n8 androidboot.console=ttyMSM0 quiet androidboot.hardware=qcom msm_rtb.filter=0x37 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 sched_enable_hmp=1 sched_enable_power_aware=1 service_locator.enable=1 swiotlb=1 androidboot.configfs=true androidboot.usbcontroller=a800000.dwc3 icnss.quirks=416 log_buf_len=16M
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_FLASH_BLOCK_SIZE := 262144
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_SOURCE := kernel/asus/Z01KD_1
TARGET_KERNEL_CONFIG := ze554kl-user-sdm660-perf_defconfig
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb

# Partitions. These are the sizes read back from the running device
# (/proc/partitions and /dev/block/by-name), not vendor documentation:
# boot/recovery are 32 MiB, system is 4.5 GiB, userdata is ~52.6 GiB.
BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 4831838208
BOARD_USERDATAIMAGE_PARTITION_SIZE := 56465128448
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PERSISTIMAGE_PARTITION_SIZE := 33554432
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
# The ze554kl defconfigs do not enable CONFIG_F2FS_FS (the built kernel has
# "# CONFIG_F2FS_FS is not set"), so only ext4 is usable for /data and /cache.
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_COPY_OUT_VENDOR := system/vendor

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.qcom

# SELinux: enforcing since phase 4 (see kernel cmdline note above).
# sdm660 is a CAF UM platform, so pull in
# the legacy-um vendor policy (device/qcom/sepolicy-legacy-um): it defines the
# QCOM domains (cnd, netmgrd, tee/qseecomd, vendor_msm_irqbalanced, hvdcp,
# vendor_pd_mapper, rmt_storage, ipacm, thermal-engine, sensors, ...) and the
# device/genfs labels (/dev/diag, /dev/qseecom, /dev/media*, spmi
# power_supply/leds, venus subsys) that AOSP policy does not know. Without it
# those daemons all run in the init domain and trip ~2k AVC denials per boot.
# Our own sepolicy/vendor (added last) carries only Z01KD_1-specific labels
# and supplemental allows on top of it.
include device/qcom/sepolicy-legacy-um/SEPolicy.mk
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# legacy-um predates Android 11 ioctl xperm neverallows: AOSP's
# "allow domain dev_type:lnk_file r_file_perms" (ioctl included) expands over
# legacy-um's device types/domains into ~128k neverallowxperm failures, and
# several legacy rules use plain socket/file ioctl allows. Skip the
# neverallow *check* for userdebug/eng builds (the compiled policy is
# unchanged) so the policy builds at all; our own rules above still avoid
# neverallow-banned patterns. A user build must revisit this.
ifneq (,$(filter userdebug eng, $(TARGET_BUILD_VARIANT)))
SELINUX_IGNORE_NEVERALLOWS := true
endif

# Treble
BOARD_VNDK_VERSION := current

# HIDL
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/manifest.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/compatibility_matrix.xml

# Audio
# Android 10 dropped the legacy .conf audio policy format; the XML policy
# (configs/audio/audio_policy_configuration.xml) is the only supported path.
USE_XML_AUDIO_POLICY_CONF := 1

# WiFi
# BOARD_WLAN_DEVICE=qcwcn selects the Qualcomm WiFi HAL implementation: it
# (a) enables hardware/qcom/wlan-caf/qcwcn (libwifi-hal-qcom,
#     lib_driver_cmd_qcwcn) and (b) makes frameworks' libwifi-hal.so link
#     libwifi-hal-qcom + libcld80211 instead of the AOSP fallback stub.
# Without this flag libwifi-hal.so is built with wifi_hal_fallback.cpp,
# so every WiFi HAL call was a no-op.
# WPA_SUPPLICANT_VERSION gates external/wpa_supplicant_8 entirely
# (wpa_supplicant binary + libwpa_client + lib_driver_cmd_qcwcn).
BOARD_WLAN_DEVICE := qcwcn
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_qcwcn
# Deliberately NOT set: WIFI_HIDL_UNIFIED_SUPPLICANT_SERVICE_RC_ENTRY makes
# external/wpa_supplicant_8 install a second "service wpa_supplicant" stanza next
# to the one in rootdir/etc/init.qcom.rc, and init rejects a duplicate name.

# Inherit from the proprietary version
-include vendor/asus/Z01KD_1/BoardConfigVendor.mk
