# Copyright (C) 2024 droidless
#
# Props — ArrowOS parity where it does not conflict with droidless'
# minimal / low-power philosophy. GMS, setup-wizard and OTA props are
# deliberately NOT carried over: droidless ships no Google services.

# One-handed mode support (framework feature, off by default)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.support_one_handed_mode=true

# SurfaceFlinger frame-rate threshold — lower idle refresh switching cost
PRODUCT_VENDOR_PROPERTIES += \
    debug.sf.frame_rate_multiple_threshold=60

# Disable launcher blur on app launch (GPU cost)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.launcher.blur.appLaunch=false

# Disable StrictMode extra features on non-eng builds (CPU cost)
ifneq ($(TARGET_BUILD_VARIANT),eng)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.strictmode.disable=true
endif

# Storage manager enabled (framework feature)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.storage_manager.enabled=true

# Tethering without provisioning app
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    net.tethering.noprovisioning=true

# Media recorder metadata
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    media.recorder.show_manufacturer_and_model=true

# SystemUI compiler filter — AOT speed for the two hot system apps
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    dalvik.vm.systemuicompilerfilter=speed

# droidless power policy — no rescue party, no background tracing
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.disable_rescue=true
