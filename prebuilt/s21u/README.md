# Galaxy S21 Ultra 5G Snapdragon (SM8350) Prebuilt Runtime

Patched ARM64 binaries for Samsung Galaxy S21 Ultra 5G (`SM-G998U/U1/W/0`, `p3q`, `SM8350` / Adreno 660).
Tested on `SM-G998U1` (Android 15, iOS 27.3 `24C69`, `dfroot-s21` temproot).

## Fixed / working

- 120 Hz Home Screen without black-box glitches (`TU_DEBUG=sysmem` default on `SM8350`, UBWC kept on)
- Rear flashlight ON/OFF (uses `/sys/class/camera/flash/rear_flash` when `torch-sec1` is present)
- Backlight oscillation stopped (host ALS forwarding disabled on `SM-G998*`)
- Front & rear photo camera and wide/ultrawide switching (`IDisplayConfig@2.0` HIDL stand-in + zoom clamped to `1.0..=100.0` for Samsung TsAwb HAL)
- Front video
- Wi-Fi (WPA2) and in-place return to One UI (hold Vol Up + Vol Down for 3s)

## Not fixed / known issues

- Rear video is black (`oneios-camera` streams `1920x1080@30 NV12`, but `cameracaptured` renders 0 GPU frames; guest ISP/V54 issue)
- Screen dims in Camera Video mode (iOS HDR/EDR viewfinder scaling on an SDR panel; Android backlight sysfs does not change)
- App Store / iTunes Store placeholder icons (upstream iOS 27.3 limitation)

## Install (from One UI)

1. Stage the stock OneiOS runtime in `/data/local/tmp/oneios/runtime/` first.
2. Copy this folder to the phone and run:
   ```sh
   su -c "sh /path/to/prebuilt/s21u/install-s21u.sh"
   ```
3. Boot directly via `oneios_switch.sh` (do not tap Boot in the OneiOS app or it will re-extract stock binaries):
   ```sh
   su -c "runcon u:r:ksu:s0 /system/bin/sh /data/local/tmp/oneios/oneios_switch.sh"
   ```
4. Hold **Vol Up + Vol Down (3s)** to return to One UI.
