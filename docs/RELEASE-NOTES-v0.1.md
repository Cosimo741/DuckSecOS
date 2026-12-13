# DuckSecOS v0.1 — Release Notes

First public prototype by DuckSec, 13 December 2026.

## Highlights
- Arch Linux base with KDE Plasma colorful desktop
- Circular DuckSec logo at the top right of the wallpaper
- Daily apps: Firefox, LibreOffice, VS Code, VLC, GIMP, Python, Git, Docker
- Selected cybersecurity tools from official Arch repositories
- UEFI and legacy BIOS boot, plus safe graphics entry
- Generic hardware support: linux-firmware, Intel/AMD microcode, Mesa, Intel/AMD/Nouveau drivers

## ISO
- Size: about 4.5 GB (4,481,728,512 bytes for the first local build)
- SHA-256: `ffe602c1c6a10031292aba1a262d0c042da1efceb49cac5ef068e894a2a3b7e9`

## Known limits
- Prototype: limited hardware testing
- No graphical installer yet; use `archinstall`
- Live USB does not save changes without persistence setup
- Burp Suite, Feroxbuster and Dirb are optional AUR installs, not preinstalled
- Secure Boot may need to be disabled
