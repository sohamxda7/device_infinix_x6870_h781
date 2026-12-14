#
# BoardConfig.mk - Infinix Note 50s 5G+ (X6870 / codename x6870_h781) - DEVICE part
# OrangeFox recovery device tree - branch fox_14.1 (nebrassy twrp-14 manifest, Android 14 build base)
#
# Platform, arch, vendor_boot layout, safety asserts, SELinux, the recovery-root post-processing, the four partition sizes, the fstab,
# theme, brightness and the input blacklist are in device/infinix/mt6878-common/BoardConfigCommon.mk (values proven equal on both
# analysed phones). This file holds only what is a property of THIS phone.
# Every value below is cross-checked against the device's own stock images (firmware 160SP03, active
# slot) or the public same-device tree hiddenruins/infinix-x6870-recovery. Source line numbers quoted
# in older comments refer to the TWRP tree and may be stale for fox_14.1.
#

DEVICE_PATH := device/infinix/x6870_h781
COMMON_PATH := device/infinix/mt6878-common

# Both dirs' recovery/root are copied, common first, the device last (build/make core/Makefile:2550-2554, :2752-2753):
# a device file of the same path replaces the common one. tools/make_image.sh checks the common safety files byte for byte.
TARGET_RECOVERY_DEVICE_DIRS := $(COMMON_PATH) $(DEVICE_PATH)

# Layer 2 of the safety design: the guarded device vendorsetup.sh exports FOX_DEVICE_ENV. If the guard skipped it
# (FOX_BUILD_DEVICE not exported before envsetup) OF_SCREEN_H / FOX_TARGET_DEVICES would be missing: stop instead.
ifneq ($(FOX_DEVICE_ENV),x6870_h781)
$(error FOX_DEVICE_ENV is '$(FOX_DEVICE_ENV)', expected x6870_h781: export FOX_BUILD_DEVICE=x6870_h781 BEFORE sourcing build/envsetup.sh (tools/build.sh does this))
endif

# Firmware identity: equals the phone's firmware X6870-16.3.0.160SP03 (50s dump, props). The PREPARE step of the common file writes
# them into the built prop.default; tools/build.sh compares them with SPL / ANDROID_RELEASE of device.conf.
OFOX_SPL             := 2026-10-05
OFOX_ANDROID_RELEASE := 16

include $(COMMON_PATH)/BoardConfigCommon.mk

# Partition size (bytes), verified against the device GPT (50s dump). The other four sizes are in the common file.
BOARD_SUPER_PARTITION_SIZE             := 12616736768

# ------------------------------------------------------------------------------
# Recovery / OrangeFox (fox_14.1): screen density (device); fstab, theme, brightness, input blacklist are common.
# ------------------------------------------------------------------------------
TARGET_SCREEN_DENSITY                  := 440

# ---- Touch kernel modules ----
# The touch controller is FocalTech, whose .ko live in odm_dlkm. TWRP's module loader
# (kernel_module_loader.cpp) searches only /lib/modules, /vendor/lib/modules* and
# /vendor_dlkm/lib/modules, never /odm*, so the .ko are shipped into the recovery fragment's
# /lib/modules (recovery/root/lib/modules/{adaptive-ts.ko,focaltech_ft3683g.ko}).
# Two flags are required:
#   * TW_LOAD_VENDOR_MODULES is the master gate (partitionmanager.cpp:82 and :499 #ifdef); empty = the loader
#     is compiled out. Its value is a space-separated .ko list (kernel_module_loader.cpp:6 split_string).
#     It is PER DEVICE: listing a module that is not shipped makes the loader chase it through /vendor.
#   * TW_LOAD_VENDOR_BOOT_MODULES (common): see BoardConfigCommon.mk.
# Dependencies: recovery/root/lib/modules/modules.dep is the stock frag0 modules.dep (248 absolute lines)
# plus 2 appended absolute lines for the touch modules (adaptive-ts.ko: and focaltech_ft3683g.ko:
# adaptive-ts.ko). The 4 deeper dependencies of adaptive-ts (tnek, transsion_tranlog, opsMediator,
# mtk_disp_notify) are already loaded by first_stage_init in recovery (all in frag0's
# modules.load.recovery), so adaptive-ts loads cleanly, then focaltech. The loader runs in userspace
# after init, so a failed load only logs.
# The list holds only the 2 modules this FocalTech unit uses. Listing modules that are not shipped
# (Goodix alternates) would make the loader mount /vendor and /vendor_dlkm chasing them; with exactly 2,
# both load from /lib/modules and the loader exits early. Goodix drivers would not bind FocalTech
# hardware anyway.
# adaptive-ts.ko is the stock odm_dlkm module with one byte changed (see README): the stock module
# refuses to load in recovery boot mode.
# vermagic of both = 6.1.157-android14-11-g96f885be21ae (ABI-safe via modversions).
TW_LOAD_VENDOR_MODULES                 := "adaptive-ts.ko focaltech_ft3683g.ko"

# Not set here, deliberately: BOARD_RECOVERY_IMAGE_PREPARE (common; a second definition would drop the safety seds)
# and BOARD_SEPOLICY_DIRS (common only: permissive.te lives in the common repo).
