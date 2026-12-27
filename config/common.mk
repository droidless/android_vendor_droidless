# Copyright (C) 2024 droidless
#
# droidless vendor common — ArrowOS-style feature layer.
# Mirrors vendor/arrow/config/common.mk adapted for Android 15 / droidless.

include vendor/droidless/config/version.mk

# Overlays
PRODUCT_PACKAGE_OVERLAYS += \
    vendor/droidless/overlay/common

PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += \
    vendor/droidless/overlay/common

# Build optimizations (ArrowOS parity)
PRODUCT_MINIMIZE_JAVA_DEBUG_INFO := true
PRODUCT_ART_TARGET_INCLUDE_DEBUG_BUILD := false

# Disable vendor restrictions
PRODUCT_RESTRICT_VENDOR_FILES := false

# Props
include vendor/droidless/config/props.mk

# Extra build helpers
include vendor/droidless/config/build_helpers.mk
