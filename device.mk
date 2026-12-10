    
# PRODUCT_SHIPPING_API_LEVEL := 26 makes linkerconfig write an isolated vendor
# namespace whose permitted_paths stop at /system/vendor, which no 8.1/10 blob
# can cross. TARGET_COPY_OUT_VENDOR is system/vendor, so the Treble split is
# fiction here; the legacy configuration keeps /system and vendor in one namespace.
PRODUCT_FULL_TREBLE_OVERRIDE := false

# Linker namespace: let the vendor namespace resolve platform libs from
# /system/lib[64] (the vendor tree is 8.1/10 mixed, /system/lib/vndk-29 is not
# populated for this non-Treble target).
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/ld.config.29.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/ld.config.29.txt

# MindTheGapps drops no whitelist of its own here and ro.control_privapp_permissions
# is enforce, so an unlisted signature|privileged request aborts system_server from
# PermissionManagerService.systemReady before any app process starts.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-google.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-google.xml

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/a2dp_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/a2dp_audio_policy_configuration.xml \
    $(LOCAL_PATH)/configs/audio/audio_effects.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.conf \
    $(LOCAL_PATH)/configs/audio/audio_output_policy.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_output_policy.conf \
    $(LOCAL_PATH)/configs/audio/audio_output_policy_24bit.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_output_policy_24bit.conf \
    $(LOCAL_PATH)/configs/audio/audio_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info.xml \
    $(LOCAL_PATH)/configs/audio/audio_platform_info_extcodec.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info_extcodec.xml \
    $(LOCAL_PATH)/configs/audio/audio_platform_info_skush.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info_skush.xml \
    $(LOCAL_PATH)/configs/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    $(LOCAL_PATH)/configs/audio/audio_policy_configuration_24bit.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration_24bit.xml \
    $(LOCAL_PATH)/configs/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    $(LOCAL_PATH)/configs/audio/audio_tuning_mixer.txt:$(TARGET_COPY_OUT_VENDOR)/etc/audio_tuning_mixer.txt \
    $(LOCAL_PATH)/configs/audio/audio_tuning_mixer_tasha.txt:$(TARGET_COPY_OUT_VENDOR)/etc/audio_tuning_mixer_tasha.txt \
    $(LOCAL_PATH)/configs/audio/audio_tuning_mixer_tavil.txt:$(TARGET_COPY_OUT_VENDOR)/etc/audio_tuning_mixer_tavil.txt \
    $(LOCAL_PATH)/configs/audio/graphite_ipc_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/graphite_ipc_platform_info.xml \
    $(LOCAL_PATH)/configs/audio/listen_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/listen_platform_info.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_ZE554KL.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_ZE554KL.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_ZE554KL_24bit.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_ZE554KL_24bit.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_ZE554KL_EU.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_ZE554KL_EU.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_ZE554KL_EU_24bit.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_ZE554KL_EU_24bit.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_i2s.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_i2s.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_mtp.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_skus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_skus.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_skush.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_skush.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_wcd9326.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_wcd9326.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_wcd9335.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_wcd9335.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_wcd9340.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_wcd9340.xml \
    $(LOCAL_PATH)/configs/audio/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/r_submix_audio_policy_configuration.xml \
    $(LOCAL_PATH)/configs/audio/sound_trigger_mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths.xml \
    $(LOCAL_PATH)/configs/audio/sound_trigger_mixer_paths_wcd9330.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths_wcd9330.xml \
    $(LOCAL_PATH)/configs/audio/sound_trigger_mixer_paths_wcd9335.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths_wcd9335.xml \
    $(LOCAL_PATH)/configs/audio/sound_trigger_mixer_paths_wcd9340.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths_wcd9340.xml \
    $(LOCAL_PATH)/configs/audio/sound_trigger_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_platform_info.xml \
    $(LOCAL_PATH)/configs/audio/surround_sound_rec_5.1.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/surround_sound_rec_5.1.cfg \
    $(LOCAL_PATH)/configs/audio/surround_sound_rec_AZ.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/surround_sound_rec_AZ.cfg \
    $(LOCAL_PATH)/configs/audio/usb_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usb_audio_policy_configuration.xml \

# GPS
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/gps/apdr.conf:$(TARGET_COPY_OUT_VENDOR)/etc/apdr.conf \
    $(LOCAL_PATH)/configs/gps/flp.conf:$(TARGET_COPY_OUT_VENDOR)/etc/flp.conf \
    $(LOCAL_PATH)/configs/gps/gps.conf:$(TARGET_COPY_OUT_VENDOR)/etc/gps.conf \
    $(LOCAL_PATH)/configs/gps/izat.conf:$(TARGET_COPY_OUT_VENDOR)/etc/izat.conf \
    $(LOCAL_PATH)/configs/gps/lowi.conf:$(TARGET_COPY_OUT_VENDOR)/etc/lowi.conf \
    $(LOCAL_PATH)/configs/gps/sap.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sap.conf \

# IRQ
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/msm_irqbalance.conf:$(TARGET_COPY_OUT_VENDOR)/etc/msm_irqbalance.conf \
    $(LOCAL_PATH)/configs/msm_irqbalance_sdm630.conf:$(TARGET_COPY_OUT_VENDOR)/etc/msm_irqbalance_sdm630.conf \

# IRSC
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sec_config:$(TARGET_COPY_OUT_VENDOR)/etc/sec_config \

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/keylayout/goodixfp.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/goodixfp.kl \
    $(LOCAL_PATH)/configs/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl \
    $(LOCAL_PATH)/configs/keylayout/fts_ts.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/fts_ts.kl \
    $(LOCAL_PATH)/prebuilts/init/init.goodix.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.goodix.rc \

# Fingerprint navigation: gxFpDaemon's FpService constructor reads
# persist.sys.fp.navigation at startup. With "1" the preprocessor turns an
# idle sensor touch into a tap/click key event (F21/F19 -> HOME in
# goodixfp.kl), which is the home button this device ships with. The HAL
# suspends navigation while a biometric session (enroll/verify) is active, so
# the sensor still only feeds the fingerprint HAL there; verified on hardware
# (enroll completes, idle tap goes home).
#
# Two codes must never map to HOME, which is why they are WAKEUP in
# goodixfp.kl: 192 (KEY_F22, kernel early wake, sent on every touch while the
# fingerprint UI is up) and 102 (KEY_HOME, sent by the daemon itself on the
# image-mode finger-up). With those mapped to HOME, enrollment bounced to the
# launcher every time.
#
# init.goodix.rc enforces the same value at post-fs-data; repeat it here so the
# value is already in place when init loads properties, independent of rc
# trigger ordering.
PRODUCT_PROPERTY_OVERRIDES += \
    persist.asus.fp.wakeup=1 \
    persist.sys.fp.navigation=1

# Low power Whitelist
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/qti_whitelist.xml:system/etc/sysconfig/qti_whitelist.xml \

# Media
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    $(LOCAL_PATH)/configs/media/media_codecs_google_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_audio.xml \
    $(LOCAL_PATH)/configs/media/media_codecs_google_telephony.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_telephony.xml \
    $(LOCAL_PATH)/configs/media/media_codecs_google_video.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_video.xml \
    $(LOCAL_PATH)/configs/media/media_codecs_performance.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance.xml \
    $(LOCAL_PATH)/configs/media/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles.xml \
    $(LOCAL_PATH)/configs/media/media_profiles_V1_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml \
    $(LOCAL_PATH)/configs/media/media_profiles_vendor.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_vendor.xml \

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    frameworks/native/data/etc/android.hardware.camera.front.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.front.xml \
    frameworks/native/data/etc/android.hardware.camera.manual_postprocessing.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.manual_postprocessing.xml \
    frameworks/native/data/etc/android.hardware.camera.manual_sensor.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.manual_sensor.xml \
    frameworks/native/data/etc/android.hardware.camera.raw.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.raw.xml \
    frameworks/native/data/etc/android.hardware.ethernet.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.ethernet.xml \
    frameworks/native/data/etc/android.hardware.location.gps.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.location.gps.xml \
    frameworks/native/data/etc/android.hardware.opengles.aep.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.opengles.aep.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.gyroscope.xml \
    frameworks/native/data/etc/android.hardware.sensor.light.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.light.xml \
    frameworks/native/data/etc/android.hardware.sensor.proximity.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.proximity.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepcounter.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.stepcounter.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepdetector.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.stepdetector.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.hardware.vulkan.compute-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.compute-0.xml \
    frameworks/native/data/etc/android.hardware.vulkan.level-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.level-0.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_0_3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_0_3.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.software.sip.voip.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.sip.voip.xml \
    frameworks/native/data/etc/handheld_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/handheld_core_hardware.xml \

# App widgets feature: SystemServer only starts AppWidgetService if
# android.software.app_widgets is declared (SystemServer.java:1334), and
# SystemConfig only reads TOP-LEVEL etc/permissions dirs (subdirs are
# skipped as 'non-xml'), so it must go to system/etc/permissions.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.app_widgets.xml:system/etc/permissions/android.software.app_widgets.xml

# Public Libraries
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/public.libraries.txt:$(TARGET_COPY_OUT_VENDOR)/etc/public.libraries.txt \

# QTI
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-qti.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/privapp-permissions-qti.xml \

# Ramdisk
PRODUCT_PACKAGES += \
    init.asus.usb.rc \
    init.asus.perf.rc \
    init.qcom.factory.rc \
    init.qcom.rc \
    init.recovery.qcom.rc \
    init.target.rc \
    fstab.qcom \
    fstab.qcom.ramdisk \
    ueventd.qcom.rc \
    vendor_rfs_tree \
    root_mount_dirs \

# USB: no gadget HAL. setCurrentFunctions needs the @1.1+ gadget HAL, so
# UsbDeviceManager uses UsbHandlerLegacy and init.asus.usb.rc drives configfs
# through sys.usb.config (see the persist.sys.usb.config override below).
#
# However, UsbPortManager still needs an android.hardware.usb@1.0::IUsb port
# HAL: with no port, UsbBackend.getDataRole() is DATA_ROLE_NONE and Settings
# greys out the entire "Use USB for" section even though the legacy handler
# can apply those functions. The 4.4 kernel has neither the Type-C class nor
# the dual-role class the AOSP HAL enumerates, so usb/ ships a tiny port HAL
# that reports the msm-dwc3 role from /sys/devices/soc/a800000.ssusb/mode as
# a fixed device (UFP) port. It deliberately does not advertise role
# switching: this device's DTS wires no vbus_dwc3-supply, so dwc3 host mode
# would not turn on the PM660 OTG boost, and the charger's TYPEC_POWER_ROLE
# property is not writable from userspace. A real "Controlled by" switch would
# need kernel/DTS work, not just a HAL change.
PRODUCT_PACKAGES += \
    z01kd.hardware.usb@1.0-service

# The service links android.hardware.usb@1.0, which is a VNDK library and as
# such is only installed into the VNDK APEX.  The legacy linker namespace this
# device uses (see usb/Android.bp) does not search the APEX, so provide the
# same library in /vendor/lib64.  The prebuilt is the stripped output of the
# android.hardware.usb@1.0 module from this tree, so the ABI matches exactly.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/usb/prebuilt/lib64/android.hardware.usb@1.0.so:$(TARGET_COPY_OUT_VENDOR)/lib64/android.hardware.usb@1.0.so

# Audio: legacy policy manager config + speaker amp/route libs from stock
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_policy.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy.conf \
    $(LOCAL_PATH)/prebuilts/audio/libaudioroute.so:$(TARGET_COPY_OUT_VENDOR)/lib/libaudioroute.so \
    $(LOCAL_PATH)/prebuilts/audio/libtfa98xx.so:system/lib/libtfa98xx.so \
    $(LOCAL_PATH)/prebuilts/audio/libtfa98xxrcv.so:system/lib/libtfa98xxrcv.so \
    $(LOCAL_PATH)/prebuilts/audio/lib64/libtfa98xx.so:system/lib64/libtfa98xx.so \
    $(LOCAL_PATH)/prebuilts/audio/lib64/libtfa98xxrcv.so:system/lib64/libtfa98xxrcv.so

# Audio: A2DP HAL is only pulled in by treble_common.mk, which this
# non-Treble product never inherits
PRODUCT_PACKAGES += \
    audio.a2dp.default

# Android 11 dropped the gralloc1 path, so SF aborts with "gralloc-mapper is
# missing" unless a HIDL IMapper passthrough resolves. The 8.1-era blob cannot
# load: it still needs libhidltransport.so, removed in Android 10.
PRODUCT_PACKAGES += \
    android.hardware.graphics.mapper@2.0-impl

# RIL: without this rild takes the no-ril path and never registers IRadio.
# Also default both slots to LTE/GSM/WCDMA. Nothing else set the mode, so the
# framework fell back to WCDMA-preferred, which leaves an LTE-only SIM (Jio,
# for example) unable to register at all even though the SIM reads fine.
# Both slots are LTE-capable in hardware, but the radio is dual-standby with a
# single LTE stack: only one SIM can hold LTE at a time, the other falls back
# to GSM/WCDMA.
PRODUCT_PROPERTY_OVERRIDES += \
    rild.libpath=/vendor/lib64/libril-qc-qmi-1.so \
    ro.telephony.default_network=9,9

# 1080x1920 at 401 ppi. Nothing sets ro.sf.lcd_density - init.qcom.early_boot.sh
# never reaches set_density_by_fb - so SurfaceFlinger falls back to 160 dpi and
# the framework selects the tablet layout.
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=420

# NFC: disabled on Android 11. The stock NfcNci stack wedges in its native
# applyRouting watchdog (JNI FatalError abort every ~16 s; the process keeps
# respawning), and while wedged it never answers binder calls: SystemUI's
# main thread blocks in NfcAdapter.isEnabled() from
# PhoneStatusBarPolicy.updateNfc() and ANRs (input dispatch timeout, process
# killed/restarted; ANR traces 14:52 and 15:30 both show exactly this stack).
# With no NfcNci app, the "nfc" service is never registered,
# NfcAdapter.getDefaultAdapter() returns null, and SystemUI short-circuits.
# Revisit only with a properly ported routing stack. The HAL service and its
# hw module below stay installed (idle) so vintf remains consistent.
PRODUCT_COPY_FILES += \
    vendor/asus/Z01KD_1/proprietary/vendor/lib64/hw/nfc_nci.nqx.default.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/nfc_nci.default.so

# Seccomp
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/seccomp/mediacodec.policy:$(TARGET_COPY_OUT_VENDOR)/etc/seccomp_policy/mediacodec.policy \
    $(LOCAL_PATH)/configs/seccomp/mediaextractor.policy:$(TARGET_COPY_OUT_VENDOR)/etc/seccomp_policy/mediaextractor.policy \

# Sensors
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sensors/hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/hals.conf \

# WiFi
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/wifi/fstman.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/fstman.ini \
    $(LOCAL_PATH)/configs/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(LOCAL_PATH)/configs/wifi/wpa_supplicant.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant.conf \
    $(LOCAL_PATH)/configs/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \

# WiFi: compile HAL + supplicant from source in the tree
# (hardware/qcom/wlan-caf, external/wpa_supplicant_8). The stock 64-bit
# copies of these are absent from the firmware image, and the CAF modules
# are gated on BOARD_WLAN_DEVICE/WPA_SUPPLICANT_VERSION in BoardConfig.mk.
# libwcnss_qmi and wcnss_service are deliberately not listed: they are gated
# on TARGET_USES_QCOM_WCNSS_QMI + QCPATH, which this device never sets, so
# listing them aborts the build with a missing-module error.
PRODUCT_PACKAGES += \
    libcld80211 \
    lib_driver_cmd_qcwcn \
    libwifi-hal-qcom \
    libwpa_client \
    wpa_cli \
    wpa_supplicant \

# The vendor blobs arrive through PRODUCT_COPY_FILES, so the build never learns
# which HIDL interface libraries their DT_NEEDED entries name; without these the
# 1.3 Wi-Fi HAL, the CAS service and ipacm fail to dlopen.
PRODUCT_PACKAGES += \
    android.hardware.cas@1.1 \
    android.hardware.cas@1.2 \
    android.hardware.tetheroffload.config@1.0 \
    android.hardware.wifi@1.2 \
    android.hardware.wifi@1.3

# The vendor Wi-Fi HAL is an Android 10 binary: it registers IWifi only to 1.3 and
# reads the function table through the 10 layout, so the Android 11
# libwifi-hal.so leaves it aborting on the first configureChip. @1.4 has to be
# named because PRODUCT_COPY_FILES never says what a blob's DT_NEEDED wants.
PRODUCT_PACKAGES += \
    android.hardware.wifi@1.0-service \
    android.hardware.wifi@1.4

# The same Android 8.1 Wi-Fi HAL lists libnl.so in DT_NEEDED. Android 11 ships
# libnl only inside the VNDK apex, and the legacy default namespace
# (ro.board.first_api_level=26) does not search the apex, so the loader aborts
# before main() with "library libnl.so not found". The Wi-Fi HAL then never
# registers, and BatteryExternalStatsWorker's synchronous getSupportedFeatures()
# call blocks BatteryStatsService.syncStats(), which ANRs SystemUI on
# getStatisticsStream() (black home, no status bar). Install the system copy.
PRODUCT_PACKAGES += libnl

# wpa_supplicant carries the ISupplicant HAL itself, so its DT_NEEDED names every
# supplicant version it registers. Only @1.0 ever existed on the vendor partition,
# so the loader aborted before main() on a missing @1.1.
PRODUCT_PACKAGES += \
    android.hardware.wifi.supplicant@1.0 \
    android.hardware.wifi.supplicant@1.1 \
    android.hardware.wifi.supplicant@1.2 \
    android.hardware.wifi.supplicant@1.3

# Every binary in the stock fingerprint stack was linked on Android 8.1 and lists
# libunwind.so in DT_NEEDED without importing an unwind symbol. Android 11
# stopped installing it, so gxFpDaemon dies at exec.
PRODUCT_PACKAGES += \
    libunwind

# The stock media.omx@1.0-service is an Android 10 build product: its DT_NEEDED
# names libavservices_minijail_vendor.so, which Android 11 defines but only
# installs on request, and libminijail.so, of which it installs only the 64-bit
# copy. The 32-bit service therefore exec-fails and mediaserver hangs in
# MediaCodecList::getLocalInstance(). Asking for the module installs both
# multilib variants.
PRODUCT_PACKAGES += \
    libavservices_minijail_vendor \
    libminijail

# qcrilmsgtunnel uses the Qualcomm DPM/izat classes directly, with no
# <uses-library>, so those jars have to be on the boot classpath or it dies on
# NoClassDefFoundError. dpmserviceapp needed them too, but its ASUS build calls
# IDeviceIdleController.getIdleStateDetailed(), an ASUS framework extension that
# LineageOS 18.1 does not implement, so the persistent .dataservices process
# crash-looped forever; the APK is no longer installed (see Android.mk in the
# vendor tree). The jars are dex_import modules in vendor/asus/Z01KD_1/Android.bp
# because java.mk rejects a PRODUCT_BOOT_JARS entry defined by an Android.mk.
PRODUCT_BOOT_JARS += \
    com.qti.dpmframework \
    com.qti.location.sdk \
    dpmapi \
    izat.xt.srv \
    qcrilhook

# qcrilmsgtunnel dies at service creation on NoClassDefFoundError for
# android.hidl.base.V1_0.IBase: Android 11 exposes those jars only through
# <library> entries and the 8.0 Qualcomm APK declares none. The device-owned name
# exists because soong refuses the real module names as framework boot jars - they
# resolve into the updatable wifi/tethering apexes.
PRODUCT_BOOT_JARS += device-hidl-java-compat
# A soong java_library named only in PRODUCT_BOOT_JARS is dexpreopted but never
# installed, and a missing BCP jar makes zygote reject the boot image extension
# and re-verify services.jar on every boot.
PRODUCT_PACKAGES += device-hidl-java-compat

# dpmd is not installed: libdpmframework.so imports strdup8to16, which
# Android 11 removed from libcutils, so the daemon exec-fails at startup and
# init restart-loops it. compat/ rebuilds that symbol and the stock rc was
# overridden to LD_PRELOAD it, but the preload is not honored for the
# init-launched vendor_dpmd domain, so the daemon still cannot start. Its
# client app (com.qti.dpmserviceapp, above) is already gone for framework
# incompatibility, and telephony works without it, so neither the binary nor
# the rc is shipped (the compat sources remain for a patchdeps-style revival).
# libdpmframework.so and the boot jars above stay: inert without the daemon,
# and qcrilmsgtunnel needs the jars on the boot classpath.

# libsettings.so, pulled in by libril-qc-qmi-1.so, libril-qc-hal-qmi.so and
# libqcrilFramework.so, and the widevine blobs were linked against protobuf 3.6.
# Android 11 ships 3.9.1, which dropped symbols they import, so every rild exits
# within milliseconds of starting. LD_PRELOAD cannot carry this: init keeps the
# first definition it sees of ril-daemon and hardware/ril's rild.legacy.rc has no
# preload, so tools/patchdeps.py retargets their DT_NEEDED at a private
# libprotobuf_v37full.so - a same-named vendor copy would lose, because the
# legacy namespace searches /system/lib64 before /vendor/lib64.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libprotobuf_v37full.so:system/vendor/lib64/libprotobuf_v37full.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libprotobuf_v37full.so:system/vendor/lib/libprotobuf_v37full.so

# Android 11's BatteryService asks for android.hardware.health@2.0 and aborts
# system_server when nothing registers it, so the 1.0 blob alone boot-loops. The
# 2.1 service wants the 2.1 passthrough impl; the 2.0 -impl-default is
# recovery-only and fails the service's castFrom.
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service

# Android 11's vold calls IBootControl::getService() while holding its global
# binder mutex, so StorageManagerService.start() blocks on the other side of it
# and the watchdog kills system_server about every 103 s. interfaces/boot/1.1
# needs ro.boot.slot_suffix and the 1.0 impl needs a QCOM bootctrl module, so the
# dt-local hardware/boot service answers the single-slot state instead.
PRODUCT_PACKAGES += \
    android.hardware.boot@1.0-service-z01kd


# The files below were deployed on the running device while the ROM was
# debugged. They are prebuilt here because the stock image either ships a
# library compiled against the Android-8.1 Parcel/binder ABI, or ships no file
# at all, so a fresh `mka` now produces the verified live system byte for byte.
# Nothing here depends on an external scratch directory: the generators live in
# tools/ (parcel_abi.py, patchdeps.py, build_txysys.py, build_audio_shims.sh,
# mkldcfg.py) and read from this tree plus a built out/.
#
# The audio, gnss and camera entries are 8.1 HAL support libs taken from the
# stock image (the vendor blob dump is missing 307 files, these among them) and
# the Android-10 built services that replace the 8.1 monolithic impls.
# libtxysys.so, libaudiocommon81.so and android.hardware.gnss@18.so are
# private-SONAME copies so an 8.1 and an Android-10 build of the same library
# can coexist without overwriting a shared /system/vendor lib.
# libfp_client.so and hw/fingerprint.default.so have their stack Parcel pairs
# reflowed to the Android-10 slot size (104 -> 120): the Android-10 libbinder
# ctor in fps_hal overruns the reply Parcel and trips the stack protector in
# every Bp* proxy. Regenerate both from the vendor-tree originals with
# tools/parcel_abi.py (42 and 2 functions). The home key additionally needs
# configs/keylayout/goodixfp.kl to drop the FINGERPRINT_* labels 10 cannot
# parse.
# The deps entries are 8.1-era HAL binaries retargeted by tools/patchdeps.py at
# private copies (libbs81.so, libtxysys.so, libprotobuf_v37full.so); the halenv
# entries are the /vendor/etc/init overrides whose LD_LIBRARY_PATH or LD_PRELOAD
# makes the private copy win over the Android-10 /system one. nfc is the
# libnfc-nci.conf the Android-10 NXP stack parses and the build ships none.
# keymaster gets the same treatment: A11 deleted the keymaster 3.0 default impl,
# so @3.0-impl.so stays an 8.1 blob, but its two libraries would resolve to the
# A11 copies, and keymaster::AuthorizationSet changed layout between the releases
# - attestKey faults in AuthorizationSet::Clear on every unlock.
# tools/build_km81_shims.py builds the private-soname 8.1 pair and retargets the
# impl's DT_NEEDED at it.
# The matching lines in vendor/asus/Z01KD_1/Z01KD_1-vendor.mk are deleted so the
# stock blob cannot win the duplicate-destination race in PRODUCT_COPY_FILES.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/android.hardware.audio.common81.so:$(TARGET_COPY_OUT_VENDOR)/lib/android.hardware.audio.common81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/android.hardware.audio@2.0.so:$(TARGET_COPY_OUT_VENDOR)/lib/android.hardware.audio@2.0.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/android.hardware.audio.effect@2.0.so:$(TARGET_COPY_OUT_VENDOR)/lib/android.hardware.audio.effect@2.0.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/android.hardware.soundtrigger@2.0.so:$(TARGET_COPY_OUT_VENDOR)/lib/android.hardware.soundtrigger@2.0.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/android.hardware.tv.input@1.0.so:$(TARGET_COPY_OUT_VENDOR)/lib/android.hardware.tv.input@1.0.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libbs81.so:$(TARGET_COPY_OUT_VENDOR)/lib/libbs81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libtxysys.so:$(TARGET_COPY_OUT_VENDOR)/lib/libtxysys.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libtxysys.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libtxysys.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libeffectsconfig.so:$(TARGET_COPY_OUT_VENDOR)/lib/libeffectsconfig.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libaudiocommon81.so:$(TARGET_COPY_OUT_VENDOR)/lib/libaudiocommon81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/android.hardware.audio.common@2.0-util.so:$(TARGET_COPY_OUT_VENDOR)/lib/android.hardware.audio.common@2.0-util.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/hw/camera.sdm660.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/camera.sdm660.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/hw/android.hardware.camera.provider@2.4-impl.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/android.hardware.camera.provider@2.4-impl.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/android.hardware.gnss@18.so:$(TARGET_COPY_OUT_VENDOR)/lib64/android.hardware.gnss@18.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/vendor.qti.gnss@1.0_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib64/vendor.qti.gnss@1.0_vendor.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/hw/android.hardware.gnss@1.0-impl-qti.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.gnss@1.0-impl-qti.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/libfp_client.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libfp_client.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/hw/fingerprint.default.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/fingerprint.default.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/hw/android.hardware.camera.provider@2.4-impl.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.camera.provider@2.4-impl.so \
    $(LOCAL_PATH)/prebuilts/livepatch/bin/android.hardware.audio@2.0-service:$(TARGET_COPY_OUT_VENDOR)/bin/hw/android.hardware.audio@2.0-service \
    $(LOCAL_PATH)/prebuilts/livepatch/bin/android.hardware.audio@2.0-service:$(TARGET_COPY_OUT_VENDOR)/bin/legacy/android.hardware.audio@2.0-service \
    $(LOCAL_PATH)/prebuilts/livepatch/bin/vendor.qti.gnss@1.0-service:$(TARGET_COPY_OUT_VENDOR)/bin/hw/vendor.qti.gnss@1.0-service \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/android.hardware.audio@2.0-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.audio@2.0-service.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/bin/hw/android.hardware.drm@1.0-service.widevine:$(TARGET_COPY_OUT_VENDOR)/bin/hw/android.hardware.drm@1.0-service.widevine \
    $(LOCAL_PATH)/prebuilts/livepatch/bin/hw/android.hardware.media.omx@1.0-service:$(TARGET_COPY_OUT_VENDOR)/bin/hw/android.hardware.media.omx@1.0-service \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/libbs81.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libbs81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/hw/android.hardware.bluetooth@1.0-impl-qti.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.bluetooth@1.0-impl-qti.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/hw/android.hardware.sensors@1.0-impl.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.sensors@1.0-impl.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/hw/android.hardware.keymaster@3.0-impl.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/android.hardware.keymaster@3.0-impl.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libkeymport81.so:$(TARGET_COPY_OUT_VENDOR)/lib/libkeymport81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libsoftkeym81.so:$(TARGET_COPY_OUT_VENDOR)/lib/libsoftkeym81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/hw/android.hardware.keymaster@3.0-impl.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.keymaster@3.0-impl.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/libkeymport81.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libkeymport81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/libsoftkeym81.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libsoftkeym81.so \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/android.hardware.bluetooth@1.0-service-qti.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.bluetooth@1.0-service-qti.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/android.hardware.drm@1.0-service.widevine.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.drm@1.0-service.widevine.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/android.hardware.graphics.composer@2.1-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.graphics.composer@2.1-service.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/android.hardware.media.omx@1.0-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.media.omx@1.0-service.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/android.hardware.sensors@1.0-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.sensors@1.0-service.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/init/vendor.qti.gnss@1.0-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/vendor.qti.gnss@1.0-service.rc \
    $(LOCAL_PATH)/prebuilts/livepatch/etc/libnfc-nci.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nci.conf

# Android 10 merged libhidltransport and libhwbinder into libhidlbase and Android
# 11 ships only empty stubs under the old names, so every 8.1 vendor HAL that still
# lists one fails to dlopen. Build the shims with tools/build_hidl_shims.sh after
# a full build.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/libhidltransport.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libhidltransport.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib64/libhwbinder.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libhwbinder.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libhidltransport.so:$(TARGET_COPY_OUT_VENDOR)/lib/libhidltransport.so \
    $(LOCAL_PATH)/prebuilts/livepatch/lib/libhwbinder.so:$(TARGET_COPY_OUT_VENDOR)/lib/libhwbinder.so

# RescueParty reached LEVEL 4 (rebootPromptAndWipeUserData) during the 17.1
# bring-up boot loops; keeping it disabled is the "never wipe user data" guard.
# Drop this once the port is stable enough to survive without it.
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.disable_rescue=true


# The blobs below were pulled off the running device (PBRP backup of the
# 15.1-20261019-UNOFFICIAL-Z01KD_1 userdebug build) and are byte-identical to
# what that build actually runs. They live in prebuilts/system/<path> and are
# copied to the matching install path so a fresh build reproduces the live
# system without any manual pushing.

# Hardware feature XMLs: the live system carries these in BOTH
# system/etc/permissions and system/vendor/etc/permissions.  The vendor copy is
# already produced by the rules above; add the system copy here.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.bluetooth.xml:system/etc/permissions/android.hardware.bluetooth.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.bluetooth_le.xml:system/etc/permissions/android.hardware.bluetooth_le.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.camera.flash-autofocus.xml:system/etc/permissions/android.hardware.camera.flash-autofocus.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.camera.front.xml:system/etc/permissions/android.hardware.camera.front.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.camera.manual_postprocessing.xml:system/etc/permissions/android.hardware.camera.manual_postprocessing.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.camera.manual_sensor.xml:system/etc/permissions/android.hardware.camera.manual_sensor.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.camera.raw.xml:system/etc/permissions/android.hardware.camera.raw.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.ethernet.xml:system/etc/permissions/android.hardware.ethernet.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.location.gps.xml:system/etc/permissions/android.hardware.location.gps.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.opengles.aep.xml:system/etc/permissions/android.hardware.opengles.aep.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.compass.xml:system/etc/permissions/android.hardware.sensor.compass.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.gyroscope.xml:system/etc/permissions/android.hardware.sensor.gyroscope.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.light.xml:system/etc/permissions/android.hardware.sensor.light.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.proximity.xml:system/etc/permissions/android.hardware.sensor.proximity.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.stepcounter.xml:system/etc/permissions/android.hardware.sensor.stepcounter.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.sensor.stepdetector.xml:system/etc/permissions/android.hardware.sensor.stepdetector.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.telephony.gsm.xml:system/etc/permissions/android.hardware.telephony.gsm.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.usb.host.xml:system/etc/permissions/android.hardware.usb.host.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.vulkan.compute-0.xml:system/etc/permissions/android.hardware.vulkan.compute-0.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.vulkan.level-0.xml:system/etc/permissions/android.hardware.vulkan.level-0.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.vulkan.version-1_0_3.xml:system/etc/permissions/android.hardware.vulkan.version-1_0_3.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    $(LOCAL_PATH)/prebuilts/system/etc/permissions/handheld_core_hardware.xml:system/etc/permissions/handheld_core_hardware.xml

# android.hardware.wifi.direct.xml is deliberately not installed yet:
# FEATURE_WIFI_DIRECT makes SystemServer start WifiP2pService at boot, which
# crash-looped while the Wi-Fi HAL stack was being brought up.

# HIDL base library: the live system has android.hidl.base@1.0.so in the
# plain, vndk and vndk-sp directories of both system/ and vendor/.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/lib/vndk-sp/android.hidl.base@1.0.so:system/lib/vndk-sp/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib/vndk/android.hidl.base@1.0.so:system/lib/vndk/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/vndk-sp/android.hidl.base@1.0.so:system/lib64/vndk-sp/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/vndk/android.hidl.base@1.0.so:system/lib64/vndk/android.hidl.base@1.0.so

# HIDL client libraries.  On the running device system/lib{,64}/ holds the
# *vndk* variant of these (the direct variant is replaced) and a second
# copy of it lives in system/vendor/lib{,64}/.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/lib/android.hardware.nfc@1.0.so:system/lib/android.hardware.nfc@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib/android.hardware.radio.deprecated@1.0.so:system/lib/android.hardware.radio.deprecated@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib/android.hardware.radio@1.0.so:system/lib/android.hardware.radio@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib/android.hidl.base@1.0.so:system/lib/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib/hw/audio.a2dp.default.so:system/lib/hw/audio.a2dp.default.so \
    $(LOCAL_PATH)/prebuilts/system/lib/libcap.so:system/lib/libcap.so \
    $(LOCAL_PATH)/prebuilts/system/lib/libqservice.so:system/lib/libqservice.so \
    $(LOCAL_PATH)/prebuilts/system/lib/modules/qca_cld3/qca_cld3_wlan.ko:system/lib/modules/qca_cld3/qca_cld3_wlan.ko \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hardware.biometrics.fingerprint@2.1.so:system/lib64/android.hardware.biometrics.fingerprint@2.1.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hardware.radio.deprecated@1.0.so:system/lib64/android.hardware.radio.deprecated@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hardware.radio@1.0.so:system/lib64/android.hardware.radio@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hardware.radio@1.1.so:system/lib64/android.hardware.radio@1.1.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hardware.wifi@1.0.so:system/lib64/android.hardware.wifi@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hardware.wifi@1.1.so:system/lib64/android.hardware.wifi@1.1.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/android.hidl.base@1.0.so:system/lib64/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/lib64/libqdutils.so:system/lib64/libqdutils.so

# Vendor copies of the vndk / keymaster libraries.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hardware.configstore-utils.so:system/vendor/lib/android.hardware.configstore-utils.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hardware.configstore@1.0.so:system/vendor/lib/android.hardware.configstore@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hardware.keymaster@3.0.so:system/vendor/lib/android.hardware.keymaster@3.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hardware.nfc@1.0.so:system/vendor/lib/android.hardware.nfc@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hardware.radio.deprecated@1.0.so:system/vendor/lib/android.hardware.radio.deprecated@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hardware.radio@1.0.so:system/vendor/lib/android.hardware.radio@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/android.hidl.base@1.0.so:system/vendor/lib/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libAsusRGBSensorHAL.so:system/vendor/lib/libAsusRGBSensorHAL.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libbinder.so:system/vendor/lib/libbinder.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libcap.so:system/vendor/lib/libcap.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libhardware_legacy.so:system/vendor/lib/libhardware_legacy.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libkeymaster1.so:system/vendor/lib/libkeymaster1.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libkeymaster_messages.so:system/vendor/lib/libkeymaster_messages.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libkeymaster_portable.so:system/vendor/lib/libkeymaster_portable.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libkeymaster_staging.so:system/vendor/lib/libkeymaster_staging.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libsoftkeymaster.so:system/vendor/lib/libsoftkeymaster.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libsoftkeymasterdevice.so:system/vendor/lib/libsoftkeymasterdevice.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libtinyalsa.so:system/vendor/lib/libtinyalsa.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libui.so:system/vendor/lib/libui.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/libxml2.so:system/vendor/lib/libxml2.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/modules/qca_cld3/qca_cld3_wlan.ko:system/vendor/lib/modules/qca_cld3/qca_cld3_wlan.ko \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib/vendor.qti.hardware.factory@1.0.so:system/vendor/lib/vendor.qti.hardware.factory@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.biometrics.fingerprint@2.1.so:system/vendor/lib64/android.hardware.biometrics.fingerprint@2.1.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.configstore-utils.so:system/vendor/lib64/android.hardware.configstore-utils.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.configstore@1.0.so:system/vendor/lib64/android.hardware.configstore@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.keymaster@3.0.so:system/vendor/lib64/android.hardware.keymaster@3.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.nfc@1.0.so:system/vendor/lib64/android.hardware.nfc@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.radio.deprecated@1.0.so:system/vendor/lib64/android.hardware.radio.deprecated@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.radio@1.0.so:system/vendor/lib64/android.hardware.radio@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.radio@1.1.so:system/vendor/lib64/android.hardware.radio@1.1.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hardware.wifi@1.0.so:system/vendor/lib64/android.hardware.wifi@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/android.hidl.base@1.0.so:system/vendor/lib64/android.hidl.base@1.0.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libbinder.so:system/vendor/lib64/libbinder.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libcap.so:system/vendor/lib64/libcap.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libhardware_legacy.so:system/vendor/lib64/libhardware_legacy.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libkeymaster1.so:system/vendor/lib64/libkeymaster1.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libkeymaster_messages.so:system/vendor/lib64/libkeymaster_messages.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libkeymaster_portable.so:system/vendor/lib64/libkeymaster_portable.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libkeymaster_staging.so:system/vendor/lib64/libkeymaster_staging.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libsoftkeymaster.so:system/vendor/lib64/libsoftkeymaster.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libsoftkeymasterdevice.so:system/vendor/lib64/libsoftkeymasterdevice.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libtinyalsa.so:system/vendor/lib64/libtinyalsa.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libui.so:system/vendor/lib64/libui.so \
    $(LOCAL_PATH)/prebuilts/system/vendor/lib64/libxml2.so:system/vendor/lib64/libxml2.so

# Vendor helper scripts and binaries that only exist on the live device.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/btwifimac.sh:system/vendor/bin/btwifimac.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/get_emmc_info.sh:system/vendor/bin/get_emmc_info.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.asus.gesture.sh:system/vendor/bin/init.asus.gesture.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.class_main.sh:system/vendor/bin/init.class_main.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.crda.sh:system/vendor/bin/init.crda.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.mdm.sh:system/vendor/bin/init.mdm.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.class_core.sh:system/vendor/bin/init.qcom.class_core.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.coex.sh:system/vendor/bin/init.qcom.coex.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.early_boot.sh:system/vendor/bin/init.qcom.early_boot.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.post_boot.sh:system/vendor/bin/init.qcom.post_boot.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.sdio.sh:system/vendor/bin/init.qcom.sdio.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.sensors.sh:system/vendor/bin/init.qcom.sensors.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.sh:system/vendor/bin/init.qcom.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.usb.sh:system/vendor/bin/init.qcom.usb.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qcom.wifi.sh:system/vendor/bin/init.qcom.wifi.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/init.qti.qseecomd.sh:system/vendor/bin/init.qti.qseecomd.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/ln_fw.sh:system/vendor/bin/ln_fw.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/qca6234-service.sh:system/vendor/bin/qca6234-service.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/qmi-framework-tests/qmi_test_mt_client_init_instance:system/vendor/bin/qmi-framework-tests/qmi_test_mt_client_init_instance \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/sp:system/vendor/bin/sp \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/umount_apd.sh:system/vendor/bin/umount_apd.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/usb_prefs_seed.sh:system/vendor/bin/usb_prefs_seed.sh \
    $(LOCAL_PATH)/prebuilts/system/vendor/bin/widevine.sh:system/vendor/bin/widevine.sh

# Vendor init scripts and firmware manifests that only exist on the live device.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/vendor/etc/init/hw/init.asus.rc:system/vendor/etc/init/hw/init.asus.rc \
    $(LOCAL_PATH)/prebuilts/system/vendor/etc/init/hw/init.goodix.rc:system/vendor/etc/init/hw/init.goodix.rc \
    $(LOCAL_PATH)/prebuilts/system/vendor/etc/init/qseecomd.rc:system/vendor/etc/init/qseecomd.rc

# Modem firmware manifests (live device only).
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/vendor/firmware/modemr.jsn:system/vendor/firmware/modemr.jsn \
    $(LOCAL_PATH)/prebuilts/system/vendor/firmware/modemuw.jsn:system/vendor/firmware/modemuw.jsn

# Miscellaneous live-only system files.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/bin/dts_hpx_service:system/bin/dts_hpx_service \
    $(LOCAL_PATH)/prebuilts/system/etc/sensors_init.sh:system/etc/sensors_init.sh \
    $(LOCAL_PATH)/prebuilts/system/etc/wlfx0recovery-resource0xwlf:system/etc/wlfx0recovery-resource0xwlf

# Other live-only files.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/wlfx0recovery-from-bootbak0xwlf:system/wlfx0recovery-from-bootbak0xwlf

# Ramdisk helper scripts (live device: /sbin/diag.sh, /sbin/mntdump.sh)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/sbin/diag.sh:root/sbin/diag.sh \
    $(LOCAL_PATH)/rootdir/sbin/mntdump.sh:root/sbin/mntdump.sh \

# The stock init.qcom.rc lives in the ramdisk; the vendor copy carries the
# Lineage additions (qca_cld3 WLAN insmod, per_mgr/per_proxy, thermal-engine,
# adsprpcd, pd_mapper, hvdcp_opti, energy-awareness) and imports init.asus.rc.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.qcom.hw.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.qcom.rc \

# Live-only system properties (dalvik heap sizing + Qualcomm BT SoC name)
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapstartsize=8m \
    dalvik.vm.heapgrowthlimit=256m \
    dalvik.vm.heapsize=512m \
    dalvik.vm.heaptargetutilization=0.5 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=8m \
    qcom.bluetooth.soc=cherokee \

# init.qcom.early_boot.sh only sets ro.opengles.version for msm8937/msm8940 and
# msm8998, so on this SDM630 nothing ever defined it. ActivityTaskManagerService
# reads that property into Configuration.reqGlEsVersion, and PackageManager uses
# the result to match <uses-gl-es>, so every app that asks for GLES 2 or 3 was
# reported as not installable. The Adreno 508 driver reports OpenGL ES 3.2
# (dumpsys SurfaceFlinger "GLES:" line), which is 0x30002.
PRODUCT_PROPERTY_OVERRIDES += \
    ro.opengles.version=196610 \

# There is no USB gadget HAL in the ASUS blob set, so UsbDeviceManager falls back
# to UsbHandlerLegacy, which drives configfs through sys.usb.config. The blocks in
# init.asus.usb.rc only match the "mtp,adb" / "ptp,adb" compositions, so order
# matters: "adb,mtp" matches nothing and leaves the device unenumerated.
# On Android 11 the legacy handler seeds its screen-unlocked default functions
# only from its SharedPreferences; the frameworks/base fallback (fresh install
# only) reads this persist property, so MTP+ADB is the out-of-box default and a
# user choice in USB preferences still wins afterwards.
PRODUCT_PROPERTY_OVERRIDES += persist.sys.usb.config=mtp,adb
PRODUCT_PROPERTY_OVERRIDES += ro.adb.secure=0

# Inherit vendor
$(call inherit-product, vendor/asus/Z01KD_1/Z01KD_1-vendor.mk)
