#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from s9863a1h10 device
$(call inherit-product, device/zte/s9863a1h10/device.mk)

PRODUCT_DEVICE := s9863a1h10
PRODUCT_NAME := omni_s9863a1h10
PRODUCT_BRAND := ZTE
PRODUCT_MODEL := ZTE Blade V10 Vita RU
PRODUCT_MANUFACTURER := zte

PRODUCT_GMS_CLIENTID_BASE := android-zte

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="s9863a1h10_Natv-user 9 PPR1.180610.011 254 release-keys"

BUILD_FINGERPRINT := ZTE/GEN_RU_P963F01/P963F01:9/PPR1.180610.011/20190723.020216:user/release-keys
