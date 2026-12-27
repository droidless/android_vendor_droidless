# Copyright (C) 2024 droidless
#
# Build helpers — the ArrowOS `mka` / `brunch` / `repopick` shell
# surface, adapted for droidless (post-save/install, no Gerrit).

# Dex preopt the two hot system apps for speed (ArrowOS parity)
PRODUCT_DEXPREOPT_SPEED_APPS += \
    SystemUI \
    Launcher3QuickStep

# SIP+VoIP permission feature
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.sip.voip.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.software.sip.voip.xml

# Sensitive phone numbers list (framework feature)
PRODUCT_COPY_FILES += \
    vendor/droidless/config/permissions/sensitive_pn.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sensitive_pn.xml

# Whole-program R8 for the framework (ArrowOS parity)
SYSTEM_OPTIMIZE_JAVA ?= true
SYSTEMUI_OPTIMIZE_JAVA ?= true
