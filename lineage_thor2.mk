#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from thor2 device
$(call inherit-product, device/lens/thor2/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME                := lineage_thor2
PRODUCT_DEVICE              := thor2    
PRODUCT_MANUFACTURER        := lens       
PRODUCT_BRAND               := ALT
PRODUCT_MODEL               := AT-M140

PRODUCT_GMS_CLIENTID_BASE   := android-alt

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sys_thor2-user 14 UP1A.231005.007 RY07260901S release-keys" \
    BuildFingerprint=lens/alt_thor2/thor2:14/UP1A.231005.007/RY07260901S:user/release-keys

PRODUCT_PACKAGES := $(filter-out \
    libreference-ril \
    libril \
    librilutils \
    libaudiopreprocessing, \
    $(PRODUCT_PACKAGES))