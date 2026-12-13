#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if ! command -v mkarchiso >/dev/null 2>&1; then echo 'mkarchiso not found. On Arch: sudo pacman -S archiso' >&2; exit 1; fi
./prepare-profile.sh
mkdir -p out work
sudo mkarchiso -v -w work -o out ducksecos-profile
echo "ISO written to: $(pwd)/out"
