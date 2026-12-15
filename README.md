# LineageOS 16.0 OC for Samsung Galaxy J5 2016 (SM-J510FN / j5xnlte)

Unofficial LineageOS 16.0 (Android 9) build for the Galaxy J5 2016 (SM-J510FN), based on LineageOS and the Galaxy-MSM8916 device trees and kernel.

## Changes
- **Kernel**: CPU 1363 MHz (CPR virtual corner 9, +110 target quotient, 1.35 V ceiling unchanged), GPU 465 MHz, `cpu_boost` touch boost, retuned interactive governor. Idle at 200 MHz.
- **Eco profile**: when Android Battery Saver is on, CPU is capped at 998 MHz, GPU at 200 MHz and touch boost is off (SystemUI sets `sys.fr.eco`, init applies the values).
- **SystemUI**: no marquee on QS tiles (the marquee caused a continuous redraw at ~22 fps), instant flashlight tile (LED driven directly, the camera is not opened), softer brightness slider curve.
- **Wi-Fi**: modulated DTIM disabled (fewer disconnects on a weak signal).
- Default network mode LTE/WCDMA/GSM auto, no FM radio, updated root CAs.

SELinux is **permissive**, like the Galaxy-MSM8916 trees. The build is userdebug, signed with private release keys, with ADB authentication on.

## Sources (branch `lineage-16.0-j5-oc`)
- Kernel: https://github.com/Kidou-Software/android_kernel_samsung_msm8916/tree/lineage-16.0-j5-oc
- https://github.com/Kidou-Software/android_device_samsung_msm8916-common/tree/lineage-16.0-j5-oc
- https://github.com/Kidou-Software/android_device_samsung_j5x-common/tree/lineage-16.0-j5-oc
- https://github.com/Kidou-Software/android_device_samsung_j5xnlte/tree/lineage-16.0-j5-oc
- https://github.com/Kidou-Software/android_frameworks_base/tree/lineage-16.0-j5-oc
- https://github.com/Kidou-Software/android_lineage-sdk/tree/lineage-16.0-j5-oc (Trust: no notifications by default)

## Build
```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-16.0
mkdir -p .repo/local_manifests && cp local_manifests/j5xnlte_oc.xml .repo/local_manifests/
repo sync -c -j8
bash scripts/build.sh
```

## Credits
LineageOS, the Galaxy-MSM8916 team and contributors, TWRP, MindTheGapps.
