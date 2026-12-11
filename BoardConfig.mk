#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/lens/thor2

BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

BOARD_VENDOR_RAMDISK_FSTAB := $(DEVICE_PATH)/vendor-ramdisk/first_stage_ramdisk/fstab.mt6765

# A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    product \
    system \
    system_ext \
    vendor \
    vendor_boot

# Architecture
TARGET_ARCH                                     := arm
TARGET_ARCH_VARIANT                             := armv7-a-neon
TARGET_CPU_ABI                                  := armeabi-v7a
TARGET_CPU_ABI2                                 := armeabi
TARGET_CPU_VARIANT                              := generic
TARGET_CPU_VARIANT_RUNTIME                      := cortex-a53

# 64-bit kernel with 32-bit userspace
TARGET_KERNEL_ARCH                              := arm64

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME                    := k65v1_64_ago_g36_a32k64_k510
TARGET_BOARD_PLATFORM                           := mt6765
TARGET_NO_BOOTLOADER                            := true
BOARD_HAS_MTK_HARDWARE                          := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT    := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE        := true

# Boot Image
BOARD_BOOT_HEADER_VERSION                       := 4 
BOARD_RAMDISK_USE_LZ4                           := true
BOARD_KERNEL_SEPARATED_DTBO                     := true

BOARD_KERNEL_IMAGE_NAME                         := Image

BOARD_KERNEL_PAGESIZE                           := 4096
BOARD_KERNEL_BASE                               := 0x40078000
BOARD_KERNEL_TAGS_OFFSET                        := 0x07808000
BOARD_RAMDISK_OFFSET                            := 0x11a88000
BOARD_DTB_OFFSET                                := 0x07808000

BOARD_KERNEL_CMDLINE                            := bootopt=64S3,32N2,64N2 printk.devkmsg=on androidboot.selinux=permissive panic=5

BOARD_MKBOOTIMG_ARGS                            += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS                            += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS                            += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS                            += --dtb_offset $(BOARD_DTB_OFFSET)

# Display
TARGET_SCREEN_DENSITY                           := 220
TARGET_SCREEN_WIDTH                             := 480 
TARGET_SCREEN_HEIGHT                            := 800

# Filesystem
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE             := ext4
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE              := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE          := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE            := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE              := ext4

TARGET_USERIMAGES_USE_EXT4                      := true
TARGET_USERIMAGES_USE_F2FS                      := true

# Kernel - prebuilt
TARGET_FORCE_PREBUILT_KERNEL                    := true

ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
TARGET_PREBUILT_KERNEL                          := $(DEVICE_PATH)/prebuilt/kernel

TARGET_PREBUILT_DTB                             := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS                            += --dtb $(TARGET_PREBUILT_DTB)
BOARD_INCLUDE_DTB_IN_BOOTIMG                    := 

BOARD_PREBUILT_DTBOIMAGE                        := $(DEVICE_PATH)/prebuilt/dtbo.img
BOARD_KERNEL_SEPARATED_DTBO                     := 
endif

# Partitions
BOARD_FLASH_BLOCK_SIZE                          := 131072 
BOARD_BOOTIMAGE_PARTITION_SIZE                  := 33554432
BOARD_DTBOIMG_PARTITION_SIZE                    := 8388608
BOARD_METADATA_PARTITION_SIZE                   := 33554432 
BOARD_USERDATAIMAGE_PARTITION_SIZE              := 25540132864
BOARD_VENDORIMAGE_PARTITION_SIZE                := 314572800
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE           := 67108864

BOARD_SUPER_PARTITION_SIZE                      := 4831838208 
BOARD_SUPER_PARTITION_GROUPS                    := main

BOARD_MAIN_PARTITION_LIST   := \
    product \
    system \
    vendor \
    system_ext
BOARD_MAIN_SIZE                                 := 4829741056 

TARGET_COPY_OUT_PRODUCT                         := product
TARGET_COPY_OUT_SYSTEM_EXT                      := system_ext
TARGET_COPY_OUT_VENDOR                          := vendor

BOARD_USES_METADATA_PARTITION                   := true

-include vendor/lineage/config/BoardConfigReservedSize.mk

# Properties
#TARGET_ODM_PROP                                += $(DEVICE_PATH)/properties/odm.prop
TARGET_PRODUCT_PROP                             += $(DEVICE_PATH)/properties/product.prop
TARGET_SYSTEM_PROP                              += $(DEVICE_PATH)/properties/system.prop
TARGET_SYSTEM_EXT_PROP                          += $(DEVICE_PATH)/properties/system_ext.prop
TARGET_VENDOR_PROP                              += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB                           := $(DEVICE_PATH)/rootdir/etc/fstab.mt6765 # will not boot to recovery if set to recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT                    := BGRA_8888

#SEPolicy
include device/mediatek/sepolicy_vndr/SEPolicy.mk

BOARD_VENDOR_SEPOLICY_DIRS                      += $(DEVICE_PATH)/sepolicy/vendor
BOARD_SEPOLICY_VERS                             := 31.0

# Verified Boot
BOARD_AVB_ENABLE                                := false
# BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS                += --flags 3

# BOARD_BUILD_DISABLED_VBMETAIMAGE                := true

# # Enable chain partition for system.
# BOARD_AVB_VBMETA_SYSTEM := system system_ext product
# BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
# BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
# BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 0
# BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2

# # Enable chain partition for vendor.
# BOARD_AVB_VBMETA_VENDOR := vendor
# BOARD_AVB_VBMETA_VENDOR_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
# BOARD_AVB_VBMETA_VENDOR_ALGORITHM := SHA256_RSA2048
# BOARD_AVB_VBMETA_VENDOR_ROLLBACK_INDEX := 0
# BOARD_AVB_VBMETA_VENDOR_ROLLBACK_INDEX_LOCATION := 4

# # Enable chained vbmeta for boot images
# BOARD_AVB_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
# BOARD_AVB_BOOT_ALGORITHM := SHA256_RSA2048
# BOARD_AVB_BOOT_ROLLBACK_INDEX := 0
# BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 3
# PLATFORM_SECURITY_PATCH := 2099-12-31
# BOARD_AVB_ENABLE                                := true
 
 # BOARD_AVB_VENDOR_BOOT_KEY_PATH                  := external/avb/test/data/testkey_rsa4096.pem
# BOARD_AVB_VENDOR_BOOT_ALGORITHM                 := SHA256_RSA4096
# BOARD_AVB_VENDOR_BOOT_ROLLBACK_INDEX            := 1
# BOARD_AVB_VENDOR_BOOT_ROLLBACK_INDEX_LOCATION   := 1

# VINTF
ODM_MANIFEST_SKUS                               := dsds qsqs ss tsts
ODM_MANIFEST_DSDS_FILES                         := $(DEVICE_PATH)/vintf/odm/manifest_dsds.xml
ODM_MANIFEST_QSQS_FILES                         := $(DEVICE_PATH)/vintf/odm/manifest_qsqs.xml
ODM_MANIFEST_SS_FILES                           := $(DEVICE_PATH)/vintf/odm/manifest_ss.xml
ODM_MANIFEST_TSTS_FILES                         := $(DEVICE_PATH)/vintf/odm/manifest_tsts.xml

DEVICE_MANIFEST_FILE                            += $(DEVICE_PATH)/vintf/manifest.xml 
DEVICE_MATRIX_FILE                              += $(DEVICE_PATH)/vintf/compatibility_matrix.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE      += \
    $(DEVICE_PATH)/vintf/framework_compatibility_matrix.xml \
    hardware/mediatek/vintf/mediatek_framework_compatibility_matrix.xml

# VNDK
BOARD_VNDK_VERSION                              := current
PLATFORM_VNDK_VERSION                           := 31

# WiFi
WPA_SUPPLICANT_VERSION                          := VER_0_8_X
BOARD_WPA_SUPPLICANT_DRIVER                     := NL80211
BOARD_HOSTAPD_DRIVER                            := NL80211
WIFI_DRIVER_STATE_CTRL_PARAM                    := "/dev/wmtWifi"
WIFI_DRIVER_STATE_ON                            := "1"
WIFI_DRIVER_STATE_OFF                           := "0"
WPA_SUPPLICANT_USE_AIDL                         := true

PROUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.adb.secure=0 \
    ro.debuggable=1 \
    persist.sys.usb.config=adb

# Inherit the proprietary files
include vendor/lens/thor2/BoardConfigVendor.mk