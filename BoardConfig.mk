# SPDX-License-Identifier: Apache-2.0
TARGET_BOARD_PLATFORM := sdm660
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi

BOARD_BOOT_HEADER_VERSION := 1
BOARD_KERNEL_PAGESIZE := 4096

# Kernel source/config, SELinux, AVB and partition geometry are intentionally
# not configured until validated against a same-slot stock set and the target.

