#
# Copyright (C) 2022-2026 The LineageOS Project
# Copyright (C) 2026 PixelOS
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from core 64-bit and telephony AOSP configurations
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit r5x device configuration FIRST so TARGET_SCREEN_WIDTH := 720 is set
# before vendor/custom/config/common.mk selects bootanimation_720.zip
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Inherit common PixelOS phone configuration (includes GMS, Pixel Launcher, etc.)
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

# Device identifiers (must come after all inclusions)
PRODUCT_NAME := custom_r5x
PRODUCT_DEVICE := r5x
PRODUCT_BRAND := realme
PRODUCT_MANUFACTURER := realme
PRODUCT_MODEL := realme 5 Series

PRODUCT_GMS_CLIENTID_BASE := android-oppo

# Private signing keys (generated locally on build machine; never committed)
-include vendor/lineage-priv/keys/keys.mk
