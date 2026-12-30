#!/bin/bash
set -euo pipefail

bsw_path="/srv/bsw/1.0.0"
kms="${1:?KmsOn or KmsOff is required}"

# Sample check, so a failing build can be tried with a path that contains "fail".
case "$bsw_path" in
  "" | *fail*) echo "BSW not found: '${bsw_path}'" >&2; exit 1 ;;
esac

mkdir -p dist
echo "Sample OTA, kms=${kms}, bsw=${bsw_path}" > dist/ota_package.txt
