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

# --- round 2: ART / dexpreopt for the apps that are actually on screen ---
# speed-profile for the four hot system apps; everything else stays quicken
# (image-dex2oat-filter=quicken is set in device/droidless/droidless_base.mk),
# so boot is cheap and the launcher/SystemUI draw path stays AOT-compiled.
PRODUCT_DEXPREOPT_SPEED_APPS += \
    SystemUI \
    Settings \
    Launcher3 \
    InputDevices

# Smaller system image: strip java debug info everywhere (already true for
# target but be explicit), and stop generating a debug ART build.
PRODUCT_MINIMIZE_JAVA_DEBUG_INFO := true
SYSTEM_OPTIMIZE_JAVA := true

# --- round 3: Cuttlefish debloat hook ---
# The common layer cannot know whether the target is Cuttlefish; the product
# makefile filters its own PRODUCT_COPY_FILES (seriallogging.rc,
# init.product.rc) and writes the round-3 props. Nothing to do here beyond
# keeping the tracing gate off for every droidless target.
PRODUCT_PROPERTY_OVERRIDES += persist.traced.enable=0

# --- round 4: global droidless tuning applied to every target ---
# Keep the tracing gate off (base_system.mk re-asserts 1 after vendor props).
PRODUCT_PROPERTY_OVERRIDES += \
    persist.traced.enable=0 \
    persist.traced_perf.enable=0 \
    persist.device_config.global_settings.sys_traced=0 \
    ro.statsd.enable=false

# 15 identity + heap tuning are single-sourced in vendor/droidless/config/props.mk.
