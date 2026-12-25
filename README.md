# android_vendor_droidless

Vendor layer for the droidless Android 15 emulator firmware.

- `overlay/` — framework resource overlays (disabled setup wizard, telemetry off)
- `tools/props_pruner.py` — property classifier/pruner
- product makefiles (`droidless_base.mk`, `droidless_x86_64.mk`) mirror the device tree for the vendor side
