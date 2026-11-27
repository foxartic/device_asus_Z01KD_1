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
# The vendor tree ships ~600 Eloquent prebuilt .so/.bin blobs through
# PRODUCT_COPY_FILES; keep the legacy behaviour (no cc_prebuilt modules).
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
# Kernel 4.4.78 is incompatible with clang 12 (inline asm, constraints, global regs).
# Build with the GCC 4.9 cross-compiler instead.
TARGET_KERNEL_CLANG_COMPILE := false
TARGET_KERNEL_ADDITIONAL_FLAGS := HOSTCC=/home/harry/android/lineage/prebuilts/clang/host/linux-x86/clang-r416183b1/bin/clang
KERNEL_CC := CC=/home/harry/android/lineage/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-android-gcc
KERNEL_LD := LD=/home/harry/android/lineage/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-android-ld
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

# Bootloader
TARGET_NO_BOOTLOADER := true
TARGET_BOOTLOADER_BOARD_NAME := sdm660

# Platform
TARGET_BOARD_PLATFORM := sdm660
TARGET_BOARD_PLATFORM_GPU := qcom-adreno512

# Kernel
# androidboot.selinux=permissive matches the live device (ro.boot.selinux=permissive).
# Without it init falls back to enforcing, and this non-Treble port needs
# permissive for the ASUS proprietary blobs (audio / NFC / RIL).
# log_buf_len=16M: the WCNSS bring-up messages print in the first two seconds and
# the 256 KiB default ring is overwritten before adb comes up.
# quiet, without earlycon or user_debug: with a console=ttyMSM0 the kernel writes every
# printk synchronously to a 115200 UART, and the measured boot window emits 1.39 MB,
# about 120 s of serial time. quiet only silences the console, the 16M ring buffer
# still holds the records for dmesg over adb.
BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200,n8 androidboot.console=ttyMSM0 quiet androidboot.hardware=qcom msm_rtb.filter=0x37 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 sched_enable_hmp=1 sched_enable_power_aware=1 service_locator.enable=1 swiotlb=1 androidboot.configfs=true androidboot.usbcontroller=a800000.dwc3 androidboot.selinux=permissive icnss.quirks=416 log_buf_len=16M
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_FLASH_BLOCK_SIZE := 262144
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_SOURCE := kernel/asus/Z01KD_1
TARGET_KERNEL_CONFIG := ze554kl-user-sdm660-perf_defconfig
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3221225472
BOARD_USERDATAIMAGE_PARTITION_SIZE := 58846064640
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PERSISTIMAGE_PARTITION_SIZE := 33554432
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_COPY_OUT_VENDOR := system/vendor

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.qcom

# SELinux: the port boots permissive. The policy under sepolicy/vendor adds only
# the exec labels the ASUS blob names need; AOSP's patterns cover the stock names.
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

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
