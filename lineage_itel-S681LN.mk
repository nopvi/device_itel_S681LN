# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit device configuration
$(call inherit-product, device/itel/itel-S681LN/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := itel-S681LN
PRODUCT_NAME := lineage_itel-S681LN
PRODUCT_BRAND := Itel
PRODUCT_MODEL := itel S681LN
PRODUCT_MANUFACTURER := ITEL

PRODUCT_GMS_CLIENTID_BASE := android-transsion

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="S681LN-user 13 TP1A.220624.014 312 release-keys" \
    TARGET_DEVICE=itel-S681LN \
    PRODUCT_NAME=S681LN-GL

BUILD_FINGERPRINT := Itel/S681LN-GL/itel-S681LN:13/TP1A.220624.014/231007V1076:user/release-keys
