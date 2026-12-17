LOCAL_PATH := device/itel/S681LN

# First-stage and vendor fstab copies.
PRODUCT_COPY_FILES += \
    vendor/itel/S681LN/etc/fstab.S681LN:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.S681LN \
    vendor/itel/S681LN/etc/fstab.S681LN:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.S681LN

# A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor_boot \
    system \
    system_ext \
    vendor \
    product \
    odm \
    vendor_dlkm

PRODUCT_PACKAGES += \
    update_engine \
    update_engine_client \
    update_verifier

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=erofs \
    POSTINSTALL_OPTIONAL_system=true

# Boot control
PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-service

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.1-impl-mock

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Shipping API
PRODUCT_SHIPPING_API_LEVEL := 33

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit vendor
$(call inherit-product, vendor/itel/S681LN/S681LN-vendor.mk)
