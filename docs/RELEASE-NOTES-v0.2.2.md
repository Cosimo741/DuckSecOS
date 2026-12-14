# DuckSecOS v0.2.2 — Release Notes

14 December 2026. The cube actually rotates.

DuckSecOS is a live Linux distribution based on Arch Linux (KDE Plasma),
built for daily use and cybersecurity learning. Made by DuckSec.

## Download identity

- File: `ducksecos-2026.12.14-v022-x86_64.iso` (4,509,057,024 bytes, about 4.2 GB, x86_64)
- SHA-256: `f44ae14819bfed33c1a7dfa780746c18b9eaf508affbaf99bbd677adf2548be6`
- Verify before writing to USB:
  - Windows PowerShell: `Get-FileHash .\ducksecos-2026.12.14-v022-x86_64.iso -Algorithm SHA256`
  - Linux: `sha256sum ducksecos-2026.12.14-v022-x86_64.iso`
- Public hosting is not live yet: SourceForge distribution remains the
  first v0.3 task. Until then there is no official public download link;
  do not trust random mirrors. The checksum above is the identity of
  this release.

## Fixed in v0.2.2

- **Real rotating desktop cube:** Plasma 6's built-in Cube effect only
  opens an interactive cube view; it does not animate normal desktop
  switching, and the old CubeSlide switching animation is no longer
  shipped. v0.2.2 adds the custom `duckcube` KWin effect, based on the
  upstream Cube QML, so `Ctrl+Alt+Left/Right` rotates the cube between
  the four desktops and lands on the selected face. `Meta+C` opens the
  interactive cube; arrow keys rotate it and Enter/click selects a face.
- **Wallpaper on cube faces:** each face now shows its DuckSecOS
  wallpaper variant plus its windows, instead of a dark/empty face.
- Confirmed live by DuckSec in VirtualBox on 14 December 2026: the
  switch rotates between faces as intended. The test VM used VMSVGA,
  128 MB VRAM and 3D acceleration enabled.

## Carried over from v0.2.1

- Animated duck wallpaper with exactly one duck, static fallback.
- Four desktops: 1 Daily / 2 Lab / 3 Code / 4 Chill.
- DuckSecOS SDDM login theme, avatar, menu icon, Plymouth splash,
  dark teal theme and floating panel with pager.
- Daily apps and selected security tools unchanged. Security tools are
  for your own systems, local labs, CTFs and authorized bug-bounty
  scope only. No jamming/deauthentication tools.

## Boot and live session

- UEFI (systemd-boot) and legacy BIOS (syslinux), plus a safe graphics
  (`nomodeset`) entry. Write with Rufus in **DD mode**, Ventoy, or `dd`
  on Linux; writing erases the USB drive.
- Live user `duck` with autologin and passwordless sudo **in the live
  session only**.
- Secure Boot: this ISO is not signed; disable Secure Boot if the USB
  does not start.

## Known limits

- No graphical installer yet (Calamares planned for v0.3).
- No persistence on a plain DD-written live USB.
- NVIDIA proprietary driver not included (Nouveau open driver).
- Public ISO hosting still pending; verify the SHA-256 above.
