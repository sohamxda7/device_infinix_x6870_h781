#!/bin/bash
# vendorsetup.sh (DEVICE) - Infinix Note 50s 5G+ (x6870_h781) - OrangeFox fox_14.1
# ---------------------------------------------------------------------------
# build/envsetup.sh sources every vendorsetup.sh under device/ in the caller's shell. This file holds the values that are
# per device and are read from the ENVIRONMENT (OrangeFox reads FOX_*/OF_* from the environment, wiki dev/building), so it is
# GUARDED by FOX_BUILD_DEVICE (the OrangeFox-standard variable; tools/build.sh exports it). The guard SKIPS silently, so the device
# BoardConfig.mk stops the build with an error when the sentinel FOX_DEVICE_ENV below is missing (layer 2 of the safety design):
# a skipped file can never produce an image with another device's (or no) screen size / zip-assert names.
# Hand build: export FOX_BUILD_DEVICE=x6870_h781 BEFORE `source build/envsetup.sh` (README). The safety exports/unsets are in
# ../mt6878-common/vendorsetup.sh (no guard, always sourced).
# ---------------------------------------------------------------------------
[ "${FOX_BUILD_DEVICE:-}" = x6870_h781 ] || return 0

# Device-independent options (nano, app manager, maintainer, time zone, build user/host ...): one file for the whole family.
. "$(dirname "${BASH_SOURCE[0]}")/../mt6878-common/fox_options.sh" || return 1

# Original OrangeFox option. The panel is 1080x2436; unset, the 1080x1920 theme is stretched 1.26875x
# vertically and the last rows of the Advanced list sit under the nav bar. Read at orangefox.mk:234,
# data.cpp:807-813. OF_STATUS_H / indents / HIDE_NOTCH stay default.
export OF_SCREEN_H=2436

# Original OrangeFox zip-assert handling. orangefox.mk:310-316 -> -DFOX_TARGET_DEVICES; twrp.cpp:466 sets
# ro.twrp.target.devices; orangefox.cpp:80-140 temporarily sets ro.product.device to the matching name
# ONLY while a zip whose assert names it is installing, then restores it. Stock Android reports
# ro.product.device=Infinix-X6870; this recovery reports x6870_h781. Nothing in decrypt (vold/keystore)
# reads ro.product.device.
export FOX_TARGET_DEVICES="Infinix-X6870,X6870"

# Sentinel: BoardConfig.mk $(error)s unless this equals the codename.
export FOX_DEVICE_ENV=x6870_h781
