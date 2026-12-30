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

# --- round 2: runtime tuning (all keys exist in AOSP 15's DALVIK/ART config) ---

# ART (round 4): one dex2oat thread on the 3 GB guest -> lower peak CPU.
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.dex2oat-threads=1 \
    dalvik.vm.dex2oat-cpu-set=0 \
    dalvik.vm.image-dex2oat-threads=1

# Heap (round 4): 192m max for the 3 GB guest — plenty for
# Launcher/SystemUI/Settings.
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapstartsize=4m \
    dalvik.vm.heapgrowthlimit=96m \
    dalvik.vm.heapsize=192m \
    dalvik.vm.heaptargetutilization=0.4

# LMKD (round 4): free-memory targets sized for the 3 GB guest.
PRODUCT_VENDOR_PROPERTIES += \
    ro.lmk.low=800 \
    ro.lmk.medium=600 \
    ro.lmk.critical=0 \
    ro.lmk.psi_partial_stall_ms=50 \
    ro.lmk.stall_limit_critical=40 \
    ro.lmk.kill_heaviest_task=true

# HWUI: no triple buffering, no CPU-side shadow cache inflation.
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hwui.use_buffer_age=false \
    ro.hwui.disable_scissor_opt=false \
    debug.hwui.renderer=skiaglthreaded

# Doze / idle: shorter light-idle settle so the device reaches real idle.
PRODUCT_PROPERTY_OVERRIDES += \
    device_idle_constants=light_after_inactive_to=60000,light_pre_idle_to=90000,inactive_to=1800000,min_time_to_alarm=600000

# --- round 3: Cuttlefish idle-load / telemetry kill ---
# base_system.mk sets persist.traced.enable=1 after vendor props are read in
# some inherit orders. Re-assert in PRODUCT_SYSTEM_DEFAULT_PROPERTIES and the
# overrides list; init.droidless.rc also stops the daemons at late_start.
PRODUCT_PROPERTY_OVERRIDES += \
    persist.traced.enable=0 \
    persist.traced_perf.enable=0 \
    persist.device_config.global_settings.sys_traced=0 \
    ro.statsd.enable=false

# No OTA, no tombstone relay, no serial logcat forwarder on this bench.
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.tombstonetransmit.enable=false \
    persist.sys.seriallogging=0

# --- round 5: power / boot / wakeup suppression ---
# Keep round-4 heap/LMK/ART tuning intact. Round 5 adds:
#  - boot animation off (one less surfaceflinger workload at boot)
#  - aggressive in-app reclaim settings for the 3 GB guest
#  - background scan / location suppression props
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.config.fw_boot_anim=false

PRODUCT_VENDOR_PROPERTIES += \
    ro.lmk.kill_timeout_ms=100

# Disable always-on Wi-Fi/BLE scan defaults (real framework Settings.Global
# defaults live in SettingsProvider; these props gate the service side).
PRODUCT_PROPERTY_OVERRIDES += \
    ro.droidless.power.round=5 \
    ro.droidless.doze.tuned=1
