#!/usr/bin/env bash
# Recreate profile pieces that Git snapshots cannot store: symlinks and the wallpaper PNG.
set -euo pipefail
cd "$(dirname "$0")"
P=ducksecos-profile/airootfs
mkdir -p "$P/etc/systemd/system/multi-user.target.wants" "$P/etc/systemd/system/sockets.target.wants"
ln -sfn /usr/share/zoneinfo/Europe/Rome "$P/etc/localtime"
ln -sfn /usr/lib/systemd/system/sddm.service "$P/etc/systemd/system/display-manager.service"
ln -sfn /dev/null "$P/etc/systemd/system/systemd-firstboot.service"
for svc in NetworkManager bluetooth cups docker ufw; do
  ln -sfn "/usr/lib/systemd/system/${svc}.service" "$P/etc/systemd/system/multi-user.target.wants/${svc}.service"
done
ln -sfn /usr/lib/systemd/system/cups.socket "$P/etc/systemd/system/sockets.target.wants/cups.socket"
BG="$P/usr/share/backgrounds/ducksecos"
if [ ! -f "$BG/ducksecos-wallpaper.png" ]; then
  if command -v rsvg-convert >/dev/null 2>&1; then
    rsvg-convert -w 1920 -h 1080 "$BG/ducksecos-wallpaper.svg" -o "$BG/ducksecos-wallpaper.png"
  elif command -v inkscape >/dev/null 2>&1; then
    inkscape "$BG/ducksecos-wallpaper.svg" --export-type=png --export-filename="$BG/ducksecos-wallpaper.png" -w 1920 -h 1080
  else
    echo "Warning: install librsvg or inkscape to render the wallpaper PNG from SVG." >&2
  fi
fi
echo "Profile prepared."
