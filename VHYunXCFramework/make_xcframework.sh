#!/bin/bash
set -euo pipefail

rm -rf *.zip
rm -rf *.xcframework


FRAMEWORKS=("VHLSS" "VhallLiveBaseApi")





for name in "${FRAMEWORKS[@]}"; do

    xcodebuild -create-xcframework -framework "${name}.framework" -output "${name}.xcframework"

    zip -r -y "${name}.xcframework.zip" "${name}.xcframework"

    zip="${name}.xcframework.zip"
    checksum=$(swift package compute-checksum "$zip")
    echo "$name: $checksum"
done