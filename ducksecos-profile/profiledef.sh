#!/usr/bin/env bash
# shellcheck disable=SC2034
iso_name="ducksecos"
iso_label="DUCKSECOS_$(date +%Y%m)"
iso_publisher="DuckSec <https://example.invalid/ducksec>"
iso_application="DuckSecOS Live v0.3-dev"
iso_version="$(date +%Y.%m.%d)"
install_dir="ducksecos"
buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86' '-b' '1M' '-Xdict-size' '1M')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/gshadow"]="0:0:400"
  ["/etc/sudoers.d/10-duck-live"]="0:0:440"
  ["/usr/local/bin/duckhelp"]="0:0:755"
  ["/usr/local/bin/ducksec-personalize"]="0:0:755"
  ["/usr/local/bin/ducksec-optional-tools"]="0:0:755"
  ["/home/duck"]="1000:1000:750"
  ["/root/customize_airootfs.sh"]="0:0:755"
)
