DEVICE_PATH := device/asus/Z01K
BOARD_VENDOR := asus


TARGET_OTA_ASSERT_DEVICE := ASUS_Z01KD_1D,Z01KD_1D,Z01KD_1,ASUS_Z01KD_1D_1,Z01K

#ROM-HACKS
#BUILD_BROKEN_DUP_RULES := true

#BOOTLOADER 
TARGET_BOOTLOADER_BOARD_NAME := Z01K
TARGET_NO_BOOTLOADER := true

# Boot animation / recovery UI
# Z01KD_1 is 1080x1920 portrait; OrangeFox fox_12.1 only ships portrait_hdpi.
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1080
TW_THEME := portrait_hdpi
TW_MAX_BRIGHTNESS := 255

#FSTAB
# Use the TWRP/OrangeFox recovery.fstab format. The Android-style fstab.qcom
# is kept for building, but it does not give OrangeFox the mount-point,
# backup, flashimg, and decryption metadata it needs.
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab

# HIDL
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/manifest.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/compatibility_matrix.xml

## Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_SMP := true

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_USES_64_BIT_BINDER := true
TARGET_BOARD_SUFFIX := _64

# Filesystems / mount support
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_COPY_OUT_VENDOR := vendor
TW_USE_TOOLBOX := true

# Kernel
BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200,n8
BOARD_KERNEL_CMDLINE += androidboot.console=ttyMSM0 androidboot.hardware=qcom
BOARD_KERNEL_CMDLINE += androidboot.configfs=true androidboot.usbcontroller=a800000.dwc3
BOARD_KERNEL_CMDLINE += earlycon=msm_serial_dm,0xc170000 msm_rtb.filter=0x37 ehci-hcd.park=3
BOARD_KERNEL_CMDLINE += sched_enable_hmp=1 sched_enable_power_aware=1
BOARD_KERNEL_CMDLINE += lpm_levels.sleep_disabled=1 service_locator.enable=1 swiotlb=1
BOARD_KERNEL_CMDLINE += user_debug=31 androidboot.selinux=permissive
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x01000000

BOARD_KERNEL_IMAGE_NAME := zImage
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_CONFIG := ze554kl-user_defconfig
# The OrangeFox cloud builder syncs a minimal manifest that does not contain
# kernel/asus/Z01K, so building from source leaves ninja with no rule for
# $(PRODUCT_OUT)/kernel. Use the fixed Image.gz-dtb shipped in this tree.
# TARGET_KERNEL_SOURCE := kernel/asus/Z01K
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/zImage

#PARTITION
# Partitions - Boot
BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432
BOARD_FLASH_BLOCK_SIZE := 262144

# Partitions - Cache
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4

# Partitions - Recovery
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432

# Partitions - System
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 4831838208
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4

# Partitions - Userdata
BOARD_USERDATAIMAGE_PARTITION_SIZE := 56465112576
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

#PLATFORM
TARGET_BOARD_PLATFORM := sdm660
TARGET_BOARD_PLATFORM_GPU := qcom-adreno512

#VINTF
PRODUCT_ENFORCE_VINTF_MANIFEST=false

# OrangeFox / device layout
OF_AB_DEVICE := 0
OF_KEEP_FORCED_ENCRYPTION := 1
OF_DONT_PATCH_ENCRYPTED_DEVICE := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_USE_TWRP_SAR_DETECT := 1
FOX_MAINTAINER_PATCH_VERSION := 1

-include vendor/asus/Z01K/BoardConfigVendor.mk
