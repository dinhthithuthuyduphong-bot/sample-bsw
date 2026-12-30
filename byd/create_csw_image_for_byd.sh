#!/bin/bash
set -euo pipefail

export BSW_IMAGE_PATH="/srv/bsw/1.0.0"
kms="${1:?KmsOn or KmsOff is required}"

# Sample check, so a failing build can be tried with a path that contains "fail".
case "$BSW_IMAGE_PATH" in
  "" | *fail*) echo "BSW not found: '${BSW_IMAGE_PATH}'" >&2; exit 1 ;;
esac

mkdir -p dist
echo "Sample OTA, kms=${kms}, bsw=${BSW_IMAGE_PATH}" > dist/ota_package.txt
