# ASUS ZenFone 4 (Z01KD / Z01KD_1)

Android 11 device tree for the ASUS ZenFone 4, Snapdragon 660 (SDM660), 4 GB RAM.

| | |
|---|---|
| Device | ASUS ZenFone 4 (ZE554KL) |
| Codename | Z01KD_1 (asserts ASUS_Z01KD_1, Z01K, Z01KD, ASUS_Z01KDA, ZE554KL) |
| SoC / platform | Snapdragon 660, `sdm660` |
| Architecture | arm64 + arm (32-bit app support) |
| Kernel | 4.4.78, `kernel/asus/Z01KD_1` |
| ROMs | LineageOS 18.1, crDroid Android 11 (v7.x) |

## One tree, two ROMs

There is no common device tree and none should be added. Hardware configuration
(`device.mk`, `BoardConfig.mk`, init, fstab, overlays, sepolicy) is shared, and
the ROM comes from whichever `vendor/lineage` the manifest checked out.

There is deliberately a single product, `lineage_Z01KD_1`, used by both ROMs.
crDroid derives its build name by stripping the `lineage_` prefix from the lunch
target (`build/make/envsetup.sh:check_product()`), and feeds that into
`LINEAGE_VERSION` and `ro.lineage.build`. A `crdroid_*` lunch target would
produce an empty build id, so do not add one.

```bash
# crDroid 11
breakfast lineage_Z01KD_1              # or: lunch lineage_Z01KD_1-userdebug
m bacon

# LineageOS 18.1, in a tree synced from the LineageOS manifest
lunch lineage_Z01KD_1-userdebug
m bacon
```

## Repositories

```
device/asus/Z01KD_1    this tree: shared hardware config + product makefile
vendor/asus/Z01KD_1    proprietary blobs, install rules, blob tooling
kernel/asus/Z01KD_1    kernel 4.4.78, defconfig, DTS/DTSI
```

All three are on branch `lineage-a11` and are used unchanged by both ROMs.
`tools/check_dependencies.sh` verifies the three are present and wired together.

## Building

Host packages are the standard Android 11 set (openjdk-8/11, git, ccache,
bison, flex, libncurses, libssl, python2 for the kernel wrapper, etc.).

The kernel needs an environment the ROM build normally provides:

* `prebuilts/python/linux-x86/2.7.5/bin` on `PATH` — the kernel's
  `CC = scripts/gcc-wrapper.py`, which is python2-only.
* `HOSTCC`/`HOSTCXX` from `prebuilts/clang/host/linux-x86/clang-r383902b`.
* `CROSS_COMPILE=prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-android-`.

`tools/validate_dts.sh` sets all of this up itself.

```bash
tools/build_crdroid.sh            # crDroid tree: lunch + m bacon
tools/build_crdroid.sh -j 16
tools/build_lineage.sh            # refuses unless vendor/lineage is LineageOS
```

Both scripts build incrementally. They never clean `out/` or the source trees.

The host `mke2fs` in some distributions is older than the host `/etc/mke2fs.conf`
and rejects `orphan_file`. If image creation fails on that, set
`MKE2FS_CONFIG` to a config without it; `build_crdroid.sh` picks up a
repository-local `mke2fs.conf` when present.

## Kernel

* Defconfig: `arch/arm64/configs/ze554kl-user-sdm660-perf_defconfig`
* Appended DTBs: `sdm660-mtp`, `sdm660-cdp`, `sdm660-qrd`,
  `ze554kl-er1-sdm660-qrd`, `sdm630-mtp`, `sdm630-cdp`,
  `sdm630-pm660a-qrd`, `ze554kl-er1-sdm630-cdp`
* Image: `Image.gz-dtb`

```bash
tools/validate_dts.sh             # compiles all 8 DTBs into out/dts-validate
```

The scratch out dir keeps the ROM build's `KERNEL_OBJ` untouched.

## Proprietary blobs

The payload is committed to `vendor/asus/Z01KD_1/proprietary` (3484 files) and
listed in `proprietary-files.txt`. Install rules live in `Z01KD_1-vendor.mk`
(`PRODUCT_COPY_FILES`) and `Android.mk` / `Android.bp` (prebuilt modules); there
is no generated makefile step.

```bash
vendor/asus/Z01KD_1/check-blobs.sh                 # list vs payload vs rules
vendor/asus/Z01KD_1/extract-files.sh --dump DIR    # re-extract from a stock dump
vendor/asus/Z01KD_1/extract-files.sh --adb         # re-extract from a stock device
```

`--dump` expects the stock install layout: `DIR/vendor/...` (or
`DIR/system/vendor/...`) for blob paths under `vendor/`, `DIR/system/...` for
the rest. Extraction stops with a nonzero status if any listed file is missing.

Three blobs are installed under a different name on purpose (two `.rc` files are
shipped as `*.rc.disabled`, and the tethering offload library goes to
`/system/lib64`); see the header of `proprietary-files.txt`.

## Tooling

| Script | Purpose |
|---|---|
| `tools/audit_device.sh` | required files, no common tree, product makefiles, copied configs |
| `tools/audit_vendor.sh` | blob inventory, payload XML, prebuilt declarations |
| `tools/audit_kernel.sh` | kernel version, defconfig, SDM660, DTB sources |
| `tools/check_dependencies.sh` | the three repos wired together; which ROM tree |
| `tools/check_blobs.sh` | wrapper for `vendor/asus/Z01KD_1/check-blobs.sh` |
| `tools/validate_dts.sh` | compiles every appended DTB |
| `tools/validate_sepolicy.sh` | board wiring, file_contexts, no permissive domains |
| `tools/validate_vintf.sh` | manifest/matrix well-formed, no duplicate HALs |
| `tools/build_crdroid.sh` | crDroid build |
| `tools/build_lineage.sh` | LineageOS build |

All exit nonzero on failure.

## Partitions and flashing

This is a non-Treble port: `TARGET_COPY_OUT_VENDOR := system/vendor`, and
`/vendor` is a separate stock partition that recovery mounts from
`by-name/vendor`. `PRODUCT_FULL_TREBLE_OVERRIDE := false`.

From the running device (`/proc/partitions` and `/dev/block/by-name`), as
recorded in `BoardConfig.mk`:

| Partition | Size |
|---|---|
| boot | 32 MiB (33554432 bytes) |
| recovery | 32 MiB (33554432 bytes) |
| system | 4.5 GiB (4831838208 bytes) |
| cache | 128 MiB |
| persist | 32 MiB |
| userdata | 56465128448 bytes (~52.6 GiB) |

`fstab.qcom` mounts `system`, `vendor`, `userdata`, `cache`, `boot`, `recovery`
and `misc` from `by-name/*`, plus sdcard and USB OTG. `userdata` and `cache`
are ext4 only: the ze554kl defconfigs do not enable `CONFIG_F2FS_FS` (the built
kernel contains `# CONFIG_F2FS_FS is not set`), so an f2fs `/data` cannot be
mounted and the ROM stays on the boot animation. `/data` uses
file-based encryption v1 (software crypto: AES-256-XTS contents,
AES-256-CTS filenames): the 4.4.78 kernel only has ext4-integrated
fscrypt (no generic `fs/crypto` v2, policy version 0 only), and
Android 11 libfscrypt rejects the CAF `+inlinecrypt_legacy` token,
so PFK/ICE are off in the kernel defconfig
(`ze554kl-fbe.fragment`) and contents are kernel software crypto.
This device has no `metadata` partition, so there is no metadata
encryption and DE/CE keys live under `/data/metadata`. Adopted
microSD (vfat) keeps `encryptable=footer` (dm-crypt), independent
of FBE. Format `/data` as ext4 **in recovery only** (see below).
Note: clean FBE installs previously stalled in post-fs-data before
vold created `/data/metadata`; that test used the ICE-on defconfig
and a sideload whose transfer dropped mid-way, so the hang is not
yet root-caused - verify with a hash-checked clean install.

Flash the OTA zip from recovery (clean flash when coming from stock), or
`fastboot flash boot boot.img` / `fastboot flash recovery recovery.img` for the
images. When wiping, format `/data` as **ext4** (recovery "format data"
with ext4 selected, or the recovery shell's `mke2fs -t ext4`): never
format it as F2FS (the kernel cannot mount it), and avoid flashing a
host-built `userdata.img`/`fastboot -w` image whose ext4 feature flags
this kernel's libfs_mgr rejects as an invalid superblock. Wiping
`persist` is not required and not recommended.

If the phone keeps booting back into recovery after installing from
recovery, a stale `boot-recovery` BCB command in `misc` is being obeyed
by the bootloader. Reboot via recovery's own **Reboot → System** (which
clears the BCB), or clear the command field from **Advanced → Terminal**
in recovery (no PC tools needed):

```sh
dd if=/dev/zero of=/dev/block/bootdevice/by-name/misc bs=32 count=1 conv=notrunc
```

then Reboot → System. From a PC, `fastboot erase misc` does the same.
Do not remove the `misc` partition or its fstab entry — recovery needs
it to clear BCB commands.

## Hardware status

Nothing here was re-verified in the session that produced this tree except
where the last column says so: most rows record what the bring-up commits
addressed, not a fresh test result. Treat "addressed" as "the code path exists
and was fixed at some point", not as "working today".

| Component | Evidence in tree | Re-verified |
|---|---|---|
| Display / composer | `TARGET_USES_HWC2` documented as required (HWC1 fallback SIGSEGVs) | no |
| Touchscreen | keylayout + stock input drivers | no |
| GPU (Adreno 512) | `qcom-adreno512`, KGSL in defconfig | no |
| Wi-Fi | `BOARD_WLAN_DEVICE := qcwcn`, libnl for the stock HAL | no |
| Bluetooth | stock `-qti` HAL, file_contexts label, overlay bools | no |
| NFC | NXP HAL label, kernel NFC fixes | no |
| Camera | livepatch `camera.sdm660`, camera provider 2.4 | no |
| Audio | audio shims, XML audio policy, mixer paths per SKU | no |
| Sensors | SSC HAL preload fix (`libutilscallstack`) | no |
| GPS | xtra-daemon disabled (Scudo crash loop), GNSS 1.0 | no |
| RIL / telephony | QTI blobs, boot jars; `dpmd` removed (dead on Android 11) and `dpmserviceapp` removed (calls an ASUS-only framework method) | no |
| Fingerprint (Goodix) | `gxFpDaemon` domain + `goodix.fp` service label, `goodixfp.b0*` firmware | yes (2026-12-09) |
| Vibrator | HAL version fix | no |
| USB | `mtp,adb` default composition | no |
| Charging | `CONFIG_ASUS_PD_CHARGER` | no |
| Thermal / suspend | stock thermal and LPM configuration | no |

## Known issues

* SELinux runs enforcing and was verified on hardware. The stock 8.1 audio /
  NFC / RIL blobs needed explicit labels and supplemental allows (see
  `sepolicy/vendor/`); collect `dmesg`/`logcat` denials before adding rules.
* The vendor tree is an 8.1/10 mix on a non-Treble layout. `PRODUCT_FULL_TREBLE_OVERRIDE
  := false` and a hand-written `configs/ld.config.29.txt` vendor namespace are
  load-bearing; changing either breaks blob loading.
* Combined 32/64-bit builds rely on `ALLOW_MISSING_DEPENDENCIES := true` and
  `BUILD_BROKEN_DUP_RULES := true`.
* Fingerprint/home touch (reported 2026-12-08, fixed 2026-12-09): touching
  the front fingerprint sensor (touch-only, not pressable) goes to the
  homescreen. Two independent bugs had to be fixed:
  1. SELinux blocked the whole sensor. `gxFpDaemon` publishes `goodix.fp` on
     `vndbinder`, but the service had no label, so it landed in
     `default_android_vndservice` and the HAL was denied
     `{ find } ... tclass=service_manager`. `goodix_sensor_init()` then failed
     with `Fp::connect failed` and the HAL respawned forever (0 prints
     enrolled, no IRQ on touch). The service now has its own
     `goodix_fp_service` type via `sepolicy/vendor/vndservice_contexts`, with
     scoped `add`/`find` allows in `sepolicy/vendor/gx_fpd.te`.
  2. The keylayout used the flag `WAKEUP`, which Android 11's KeyLayoutMap
     rejects (`Expected key flag label`). That discarded the whole file and
     the device silently fell back to `Generic.kl` (where key 102 is
     `MOVE_HOME` and F17-F23 are commented out), so no touch produced a HOME
     action.
  With the daemon reachable, nav mode makes an idle touch emit HOME
  (`GF_IOC_SENDKEY` on the kernel `goodixfp` input device: tap=831/191,
  click=189, F17/F18=187/188). That is the device's home button and is kept
  on (`persist.sys.fp.navigation=1`).
* Fingerprint vs. home button (reported 2026-12-10, fixed 2026-12-10): with
  every code mapped to HOME, the enrollment screen and biometric prompts
  bounced to the launcher on each touch, so the reader appeared broken. Two
  codes are not part of the home gesture and had to stop being HOME:
  1. Kernel early wake. The driver reports KEY_F22 (192) on every touch,
     including every sample while the fingerprint UI is up. The old
     `goodixfp.kl` mapped it to `HOME WAKE VIRTUAL`, so a touch navigated even
     with nav off. It is now `WAKEUP WAKE`: PhoneWindowManager consumes
     KEYCODE_WAKEUP (clears `ACTION_PASS_TO_USER`) and only wakes the display.
  2. Image mode. gxFpDaemon sends KEY_HOME (102) itself on the GF_INT_KEY
     finger-up during enroll/verify, which finished the enrollment activity
     every time. 102 is now `WAKEUP WAKE` too.
  `getevent -lt /dev/input/event5` on hardware shows the split: an idle tap
  produces F21/F19 (nav -> HOME), while enrollment produces only F22, i.e.
  the HAL suspends navigation during biometric sessions, so both features
  coexist. Verified: idle tap goes home, enrollment of a second fingerprint
  saves, and a screen-off tap wakes and unlocks.
* Fingerprint enrollment failed at save (reported 2026-12-10, fixed
  2026-12-10): after the HOME events were gone, enrollment still ended in
  `onError(5)`; gxFpDaemon logged `saveRegister(),result:-1` immediately after
  `qseecomd: avc denied { write } ... name="0" dev="mmcblk0p62"`. mmcblk0p62 is
  /persist: the Goodix TA stores templates through qseecomd, but the device
  tree's `/persist(/.*)? rootfs` catch-all overrode the legacy-um mapping
  (`/mnt/vendor/persist/data -> persist_drm_file`), so `tee` could not create
  files in `/persist/data/0`. `sepolicy/vendor/file_contexts` now labels
  `/persist/data` (recursively) as `persist_drm_file`, whose create perms
  qseecomd.te already grants `tee`. Verified live with `chcon -R
  u:object_r:persist_drm_file:s0 /persist/data`: enrollment saved
  (`dumpsys fingerprint` count=1) and a screen-off tap wakes and unlocks.
* SELinux log flood (fixed 2026-12-09): the ASUS charger workqueue
  (`smb-lib.c` `asus_min_monitor_work`) polls `/cache/charger/CHGLimit` every
  60 s with `filp_open()`. Since `/cache` is `0770 system:cache`, the root
  kworker counted as "other" and the lookup needed `CAP_DAC_OVERRIDE`, which
  AOSP neverallows for the kernel domain, so every cycle logged a
  `dac_read_search`/`dac_override` pair (~2.8k lines/day in MatLog).
  `init.target.rc` now restores the DAC search bit (`chmod 0771 /cache`) and
  vendor policy grants the kernel directory search on `cache_file` only.
  Verified: 0 denials over multiple monitor cycles. One benign denial remains
  at every boot: `wcnss_service` reading the plat-private
  `vendor_wigig_core_prop` (WiGig hardware is absent; the type is invisible to
  vendor policy, so it cannot be fixed from the device tree).

* Dual-SIM data (investigated 2026-12-10): the ZE554KL is 4G + 3G/2G
  dual-standby with a single LTE stack, so only one SIM can be on LTE at a
  time (ASUS spec: both slots do 3G/4G, but only one at once). An LTE-only
  SIM such as Jio must therefore be the SIM holding LTE; the other slot
  falls back to GSM/WCDMA. If an LTE-only SIM reports "no service" while
  both SIMs show `LOADED`, check that it is the default data SIM
  (`multi_sim_data_call`) and that its mode excludes nothing it needs -
  `preferred_network_mode<n>` 9 (LTE/GSM/WCDMA) is correct. A stale modem
  state can also leave a SIM on a forbidden cell after a SIM swap; a reboot
  (or airplane mode toggle) re-runs NAS selection. Registration working but
  data still dead is usually the operator: Jio answers
  `connectivitycheck.gstatic.com/generate_204` with
  `302 -> jio.com/BalanceExhaust` when the plan is exhausted, which looks
  like "no internet" but is not a ROM fault.
  `ro.telephony.default_network=9,9` gives clean installs the right
  starting point; the per-SIM mode is user data and survives updates.

## Maintenance

1. After touching the payload or install rules: `vendor/asus/Z01KD_1/check-blobs.sh`.
2. After touching DTS or the defconfig: `tools/validate_dts.sh`.
3. After touching sepolicy or VINTF: `tools/validate_sepolicy.sh`,
   `tools/validate_vintf.sh`.
4. Before publishing: `tools/audit_device.sh`, `tools/audit_kernel.sh`,
   `tools/check_dependencies.sh`.
5. Do not add `device/asus/common`, do not add a `crdroid_*` product, and keep
   ROM-specific differences out of `device.mk`.
