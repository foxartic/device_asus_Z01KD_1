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
mounted and the ROM stays on the boot animation. Encryption is
`encryptable=footer`.

Flash the OTA zip from recovery (clean flash when coming from stock), or
`fastboot flash boot boot.img` / `fastboot flash recovery recovery.img` for the
images. Wiping `persist` is not required and not recommended.

## Hardware status

Nothing here was re-verified in the session that produced this tree: no device
and no `adb` were available, so the table records what the bring-up commits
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
| RIL / telephony | QTI blobs, boot jars, native `dpmd`; `dpmserviceapp` removed (calls an ASUS-only framework method); permissive required | no |
| Fingerprint (Goodix) | `gxFpDaemon` domain, `goodixfp.b0*` firmware | no |
| Vibrator | HAL version fix | no |
| USB | `mtp,adb` default composition | no |
| Charging | `CONFIG_ASUS_PD_CHARGER` | no |
| Thermal / suspend | stock thermal and LPM configuration | no |

## Known issues

* SELinux runs permissive (`androidboot.selinux=permissive` in
  `BOARD_KERNEL_CMDLINE`). The stock 8.1 audio / NFC / RIL blobs are not fully
  labelled; do not switch to enforcing without a device to collect denials from.
* The vendor tree is an 8.1/10 mix on a non-Treble layout. `PRODUCT_FULL_TREBLE_OVERRIDE
  := false` and a hand-written `configs/ld.config.29.txt` vendor namespace are
  load-bearing; changing either breaks blob loading.
* Combined 32/64-bit builds rely on `ALLOW_MISSING_DEPENDENCIES := true` and
  `BUILD_BROKEN_DUP_RULES := true`.
* Fingerprint/home touch (reported 2026-12-08; fix in tree, on-device
  verification pending — device was unreachable when the fix was made):
  touching the front fingerprint sensor (touch-only, not pressable) must go
  to the homescreen. Chain: TA/preprocessor (gxFpDaemon via
  libfpservice+gxfingerprint) converts a nav-mode touch into a key event on
  the kernel `goodixfp` input device (tap=831->191, click=189->189,
  double-tap/early-wake=832->192; kernel `GF_EARLY_WAKE` also sends F22/192
  on touch while the screen is off), and InputReader maps it via
  `configs/keylayout/goodixfp.kl`. Fixes applied: the .kl now maps every
  touch code the daemon/kernel can emit (102/187/188/189/190/191/192) to
  `HOME WAKEUP VIRTUAL` (previously 189/190/192 were unmapped and dropped
  to Generic.kl), and `persist.sys.fp.navigation=1` /
  `persist.asus.fp.wakeup=1` are set both in init.goodix.rc (post-fs-data)
  and as system properties, since the daemon only enables nav mode if the
  prop reads "1" at startup. Still to verify on device: enroll a print
  (Settings → Security → Fingerprint; 0 prints enrolled after the /data
  format), then `getevent -lp`/`getevent` on the goodixfp device while
  touching with the screen on and off, and confirm HOME key events arrive.

## Maintenance

1. After touching the payload or install rules: `vendor/asus/Z01KD_1/check-blobs.sh`.
2. After touching DTS or the defconfig: `tools/validate_dts.sh`.
3. After touching sepolicy or VINTF: `tools/validate_sepolicy.sh`,
   `tools/validate_vintf.sh`.
4. Before publishing: `tools/audit_device.sh`, `tools/audit_kernel.sh`,
   `tools/check_dependencies.sh`.
5. Do not add `device/asus/common`, do not add a `crdroid_*` product, and keep
   ROM-specific differences out of `device.mk`.
