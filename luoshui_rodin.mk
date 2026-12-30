# LuoshuiOS product for Redmi Turbo 4 (rodin, CN model 24129RT7CC)
# Derived from crdroidandroid/android_device_xiaomi_rodin @ 17.0
# Copy to: device/xiaomi/rodin/luoshui_rodin.mk

# Inherit from the device configuration.
$(call inherit-product, device/xiaomi/rodin/device.mk)

# Inherit from the RisingOS/LineageOS configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# LuoshuiOS / RisingOS flags
RISING_MAINTAINER := "Luoshui"
TARGET_ENABLE_BLUR := true
IS_PHONE := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_SUPPORTS_BLUR := true

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := rodin
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 24129RT7CC
PRODUCT_NAME := luoshui_rodin

# 认证字段沿用设备树里的 global 指纹（BuildFingerprint 也是 global）；
# 想完全走 CN 指纹就把 OS4.0.2.0.XOJMIXM / rodin_global 换成对应 CN 版本。
PRODUCT_BRAND_FOR_ATTESTATION := $(PRODUCT_BRAND)
PRODUCT_DEVICE_FOR_ATTESTATION := $(PRODUCT_DEVICE)
PRODUCT_MODEL_FOR_ATTESTATION := $(PRODUCT_MODEL)
PRODUCT_NAME_FOR_ATTESTATION := rodin_global
PRODUCT_MANUFACTURER_FOR_ATTESTATION := $(PRODUCT_MANUFACTURER)

PRODUCT_CHARACTERISTICS := nosdcard
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="rodin-user 17 CP2A.260605.016 OS4.0.2.0.XOJMIXM release-keys" \
    BuildFingerprint=Xiaomi/rodin/missi:17/CP2A.260605.016/OS4.0.2.0.XOJMIXM:user/release-keys \
    DeviceName=rodin \
    DeviceProduct=rodin_global \
    SystemDevice=rodin \
    SystemName=rodin_global \
    RisingChipset="MediaTek Dimensity 8400-Ultra" \
    RisingMaintainer="Luoshui"
