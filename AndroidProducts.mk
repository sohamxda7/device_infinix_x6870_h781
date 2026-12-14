# AndroidProducts.mk - Infinix Note 50s 5G+ (x6870_h781)
# Registers the product and the lunch choices (OrangeFox fox_14.1 on the twrp-14 base).

PRODUCT_MAKEFILES += \
    $(LOCAL_DIR)/twrp_x6870_h781.mk

COMMON_LUNCH_CHOICES += \
    twrp_x6870_h781-ap2a-userdebug \
    twrp_x6870_h781-ap2a-eng
