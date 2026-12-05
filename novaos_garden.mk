#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/garden/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/novaos/config/common_full_phone.mk)

# Malloc
PRODUCT_DISABLE_SCUDO := true

scr_resolution := 720

PRODUCT_NAME := novaos_garden
PRODUCT_DEVICE := garden
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=google/blossom/blossom:17/CP2A.260105.004.E1/14587043:user/release-keys

# MindTheGapps Entegrasyonu
WITH_GMS := true
TARGET_GAPPS_ARCH := arm64
$(call inherit-product-if-exists, vendor/gapps/arm64/arm64-vendor.mk)
# NovaOS System Properties
PRODUCT_SYSTEM_PROPERTIES += \
    ro.novaos.brand=NovaOS Technologies \
    ro.novaos.version=1.0 \
    ro.novaos.base=LineageOS-21.0 \
    ro.novaos.codename=Garden \
    ro.build.display.id=NovaOS 1.0 (LineageOS 21.0)

# NovaOS & Apps7 Prebuilts
PRODUCT_COPY_FILES += \
    device/xiaomi/garden/novaos/etc/novaos/catalog.json:$(TARGET_COPY_OUT_SYSTEM)/etc/novaos/catalog.json \
    device/xiaomi/garden/novaos/etc/novaos/repo.conf:$(TARGET_COPY_OUT_SYSTEM)/etc/novaos/repo.conf \
    device/xiaomi/garden/novaos/etc/novaos/droidler.html:$(TARGET_COPY_OUT_SYSTEM)/etc/novaos/droidler.html \
    device/xiaomi/garden/novaos/etc/permissions/privapp-permissions-apps7.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-apps7.xml \
    device/xiaomi/garden/novaos/priv-app/Apps7/Apps7.apk:$(TARGET_COPY_OUT_SYSTEM)/priv-app/Apps7/Apps7.apk
