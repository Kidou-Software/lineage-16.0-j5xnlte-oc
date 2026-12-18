# LineageOS 16.0 OC for Samsung Galaxy J5 2016 (SM-J510FN / j5xnlte)

Unofficial LineageOS 16.0 (Android 9) build for the Galaxy J5 2016 (SM-J510FN), based on LineageOS and the Galaxy-MSM8916 device trees and kernel.

## Changes
- **Kernel**: GPU (Adreno 306) steps at 533, 590 and 620 MHz (stock 400), measured with the GCC debug clock counter; `cpu_boost` touch boost, retuned interactive governor. CPU at the stock 1209.6 MHz (see the note below).
- **Hardware**: NFC (NXP PN548 family, open-source NXP HAL, stock RF settings, no blob, no firmware download), FM radio, Samsung mDNIe screen modes via LiveDisplay 2.0 (samsung-qcom HAL), only the sensors that exist are declared.
- **Video**: software VP9 decoder removed from the codec list, so apps use the hardware H.264 decoder.
- **Eco profile**: when Android Battery Saver is on, CPU is capped at 998 MHz, GPU at 200 MHz and touch boost is off (SystemUI sets `sys.fr.eco`, init applies the values).
- **SystemUI**: no marquee on QS tiles (the marquee caused a continuous redraw at ~22 fps), instant flashlight tile (LED driven directly, the camera is not opened), softer brightness slider curve.
- **Wi-Fi**: modulated DTIM disabled (fewer disconnects on a weak signal).
- Default network mode LTE/WCDMA/GSM auto, updated root CAs.

### v1.0 CPU overclock correction
v1.0 advertised a 1363 MHz CPU step. Cycle counting (`simpleperf stat -e cpu-cycles`) shows the Cortex-A53 cores of this MSM8916 stay at ~1.205 GHz above L=63: the A53 PLL accepts and locks a higher L value and cpufreq reports it, but the cores do not run faster, while CPR raised the voltage by ~90 mV. Tested up to 1497.6 MHz with the same result. v1.1 removes it.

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
