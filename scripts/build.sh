#!/bin/bash
# Build + sign LineageOS 16.0 OC for j5xnlte.
# Keys: generate your own with development/tools/make_key into $KEYS (never publish them).
set -e
KEYS=${KEYS:-$HOME/.android-certs}
# j5 has no vendor partition: also re-sign the build tags in SYSTEM/vendor/build.prop,
# otherwise Android shows "There's an internal problem with your device" (fingerprint mismatch).
F=build/tools/releasetools/sign_target_files_apks.py
grep -q '"SYSTEM/vendor/build.prop"' $F || sed -i 's|                           "VENDOR/build.prop",|                           "VENDOR/build.prop",\n                           "SYSTEM/vendor/build.prop",|' $F
source build/envsetup.sh
lunch lineage_j5xnlte-userdebug
mka target-files-package otatools
TF=$(ls -t out/target/product/j5xnlte/obj/PACKAGING/target_files_intermediates/*target_files*.zip | head -1)
./build/tools/releasetools/sign_target_files_apks -o -d "$KEYS" "$TF" signed-target_files.zip
./build/tools/releasetools/ota_from_target_files -k "$KEYS/releasekey" --block signed-target_files.zip lineage-16.0-$(date +%Y%m%d)-OC-j5xnlte.zip
