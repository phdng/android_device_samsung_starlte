# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2022 The LineageOS Project

# Inherit from generic products, most specific first
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Product API level
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_o.mk)

# Inherit from starlte device.mk
$(call inherit-product, device/samsung/starlte/device.mk)

# PixelOS GMS
WITH_GMS := true
TARGET_DEFAULT_PIXEL_LAUNCHER := true
TARGET_SCREEN_WIDTH := 1440

# Inherit some common PixelOS stuff
$(call inherit-product, vendor/aosp/config/common_full_phone.mk)

# Device identifier, this must come after all inclusions
PRODUCT_NAME := aosp_starlte
PRODUCT_DEVICE := starlte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G960F
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# System / Product Audio (ringtones, notifications, alarms, UI sounds)
$(call inherit-product-if-exists, frameworks/base/data/sounds/AllAudio.mk)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.ringtone?=Orion.ogg \
    ro.config.notification_sound?=Argon.ogg \
    ro.config.alarm_alert?=Helium.ogg
