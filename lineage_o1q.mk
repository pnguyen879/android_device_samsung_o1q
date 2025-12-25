#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from o1q device
$(call inherit-product, device/samsung/o1q/device.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_o1q
PRODUCT_DEVICE := o1q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G9910
PRODUCT_MANUFACTURER := samsung

# Use the latest approved GMS identifiers
PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Vendor Fingerprint
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="o1quew-user 14 UP1A.231005.007 G991U1UEUAGXDE release-keys" \
    BuildFingerprint="samsung/o1quew/qssi:14/UP1A.231005.007/G991U1UEUAGXDE:user/release-keys"
