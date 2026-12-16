# SPDX-License-Identifier: Apache-2.0
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/kyocera/KYV46/device.mk)

PRODUCT_NAME := lineage_KYV46
PRODUCT_DEVICE := KYV46
PRODUCT_BRAND := KYOCERA
PRODUCT_MANUFACTURER := KYOCERA
PRODUCT_MODEL := TORQUE G04

