#
# twrp_x6870_h781.mk - OrangeFox (fox_14.1) product for Infinix Note 50s 5G+ (X6870)
# Product name keeps the twrp_ prefix: OrangeFox's lunch recipe is `lunch twrp_<device>-ap2a-eng` (wiki dev/building).
# Everything platform-wide (dynamic partitions, Virtual A/B, security patch levels, AOSP and recovery base products)
# is in the common product file. PRODUCT_DEVICE x6870_h781 and PRODUCT_NAME twrp_x6870_h781 (the lunch product and TARGET_PRODUCT are twrp_x6870_h781; OrangeFox names its OUTPUT fox_x6870 from the 2nd '_' field)
# are embedded in the built image (prop.default, #line comments, /tmp/x6870/fox_env.sh): never rename them.
#

$(call inherit-product, device/infinix/mt6878-common/common.mk)

# --- Device identity ---
PRODUCT_DEVICE       := x6870_h781
PRODUCT_NAME         := twrp_x6870_h781
PRODUCT_BRAND        := Infinix
# PRODUCT_MODEL is the release-1 value (the phone-tested image). The stock ro.product.model is 'Infinix X6870': the difference is cosmetic and kept on purpose.
PRODUCT_MODEL        := Infinix Note 50s 5G
PRODUCT_MANUFACTURER := INFINIX

# PRODUCT_OTA_ASSERT_DEVICE is not set: fox_14.1 does not read it. Zip asserts use FOX_TARGET_DEVICES in vendorsetup.sh.

# --- Firmware security patch levels (device-owned; must equal the firmware X6870-16.3.0.160SP03). The Trustonic KeyMint
#     HAL reads them once at start (see common.mk). Same values as OFOX_SPL in BoardConfig.mk. ---
PLATFORM_SECURITY_PATCH := 2026-10-05
VENDOR_SECURITY_PATCH   := 2026-10-05
