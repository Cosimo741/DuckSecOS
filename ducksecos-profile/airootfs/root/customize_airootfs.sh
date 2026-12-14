#!/usr/bin/env bash
set -euo pipefail
cp -a /etc/skel/. /home/duck/ 2>/dev/null || true
chown -R 1000:1000 /home/duck
chmod 750 /home/duck
echo 'duck:duck' | chpasswd
locale-gen
# DuckSecOS v0.2: icon cache so the duck shows in menu/panel/login
gtk-update-icon-cache -q /usr/share/icons/hicolor 2>/dev/null || true
chown 1000:1000 /home/duck/.face.icon 2>/dev/null || true
