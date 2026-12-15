#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/a41

# Inherit from mt6768-common
-include device/samsung/mt6768-common/BoardConfigCommon.mk

# Asserts
TARGET_OTA_ASSERT_DEVICE := a41,a41eea,a41xx

# Boot image
BOARD_MKBOOTIMG_ARGS += --board "SRPTA31A008"

# Display
TARGET_SCREEN_DENSITY := 420

# Kernel
TARGET_KERNEL_CONFIG := a41_defconfig
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image.gz
BOARD_KERNEL_CONFIG_FILE := $(DEVICE_PATH)/prebuilt/kernel_configs.txt
BOARD_KERNEL_VERSION := 4.14.186
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt/dtb

# Partitions
BOARD_SUPER_PARTITION_SIZE := 6828326912
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6824132608

# Inherit the proprietary files
include vendor/samsung/a41/BoardConfigVendor.mk
