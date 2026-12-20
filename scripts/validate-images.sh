#!/usr/bin/env bash
# Validates all image configurations, host overlays, and shell scripts in images/ and scripts/.
set -euo pipefail

bash -n scripts/ci-image-matrix.sh scripts/ci-build-image.sh scripts/validate-images.sh
bash -n images/archlinux-arm-rpi5/bootstrap.sh images/archlinux-x86_64/bootstrap.sh
sh -n images/alpine-arm64/bootstrap.sh

go tool github.com/bcomnes/imgbuild validate images/archlinux-x86_64/imgbuild.json

for vf in images/archlinux-arm-rpi5/hosts/*.json; do
  go tool github.com/bcomnes/imgbuild validate -var-file "$vf" images/archlinux-arm-rpi5/imgbuild.json
done

for vf in images/alpine-arm64/hosts/*.json; do
  go tool github.com/bcomnes/imgbuild validate -var-file "$vf" images/alpine-arm64/imgbuild.json
done
