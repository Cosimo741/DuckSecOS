#!/usr/bin/env bash
set -euo pipefail
# Review before running: downloads official archlinux image/packages, privileged mkarchiso.
cd "$(dirname "$0")"
docker run --rm --privileged -v "$PWD:/build" -w /build archlinux:latest bash -lc 'pacman -Sy --noconfirm archiso librsvg && ./prepare-profile.sh && mkdir -p out work && mkarchiso -v -w work -o out ducksecos-profile'
