# Galaxy S21 Ultra 5G Snapdragon (SM8350) Prebuilt Runtime Patch

Prebuilt ARM64 binaries for Samsung Galaxy S21 Ultra 5G (`SM-G998U/U1/W/0`, `p3q`, `SM8350` / Adreno 660, Android 15):

- `xnuhost-s21u` — defaults `TU_DEBUG=sysmem` on `SM8350` (fixes 120 Hz Home Screen glitches), prefers `/sys/class/camera/flash/rear_flash` when `torch-sec1` is present, disables under-display TMD4912 ALS on `SM-G998*`.
- `oneios-camera-s21u` & `camctl-s21u` — adds `vendor.display.config@2.0::IDisplayConfig/default` HIDL stand-in and clamps missing `CONTROL_ZOOM_RATIO_RANGE` to `1.0..=100.0`.

## Usage (on device, from One UI)

1. Stage the stock OneiOS runtime in `/data/local/tmp/oneios/runtime/` first.
2. Copy this folder to the phone and run:
   ```sh
   su -c "sh /path/to/prebuilt/s21u/install-s21u.sh"
   ```
3. Boot directly via `oneios_switch.sh` (do **not** tap Boot in the OneiOS app or it will re-extract stock binaries):
   ```sh
   su -c "runcon u:r:ksu:s0 /system/bin/sh /data/local/tmp/oneios/oneios_switch.sh"
   ```
4. Hold **Vol Up + Vol Down (3s)** to return to One UI.
