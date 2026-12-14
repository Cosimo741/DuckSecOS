# DuckSecOS v0.2.1 — Release Notes

14 December 2026. "Duck everywhere", fixed: exactly one duck.

DuckSecOS is a live Linux distribution based on Arch Linux (KDE Plasma),
built for daily use and cybersecurity learning. Made by DuckSec.

## Download identity

- File: `ducksecos-2026.12.14-v021-x86_64.iso` (about 4.2 GB, x86_64)
- SHA-256: `1afd91dd7aa141d6714eb46a14e16f67f13d73d021bbbe67659131f7b80d2b41`
- Verify before writing to USB:
  - Windows PowerShell: `Get-FileHash .\ducksecos-2026.12.14-v021-x86_64.iso -Algorithm SHA256`
  - Linux: `sha256sum ducksecos-2026.12.14-v021-x86_64.iso`
- Public hosting is not live yet: SourceForge distribution is the first
  v0.3 task (see ROADMAP.md). Until then there is no official public
  download link; do not trust random mirrors. The checksum above is the
  identity of this release.

> Profile note: documentation/help improvements made after this ISO was
> built are staged in the profile for the next build (labelled
> v0.3-dev). They do not change this ISO or its hash.

## What's new since v0.1

- **Single-duck fix (v0.2.1):** in v0.2 the animated wallpaper drew its
  duck and "DuckSecOS / made by DuckSec" text on top of a background
  image that already contained them, so they appeared doubled and
  shifted. v0.2.1 uses a clean background; the QML layer draws the
  duck and text exactly once, fully inside the screen.
- **Animated wallpaper** (`org.ducksec.wallpaper`): teal/violet gradient,
  rising bubbles, bobbing duck top right, glow hue follows the time of
  day, lightweight QML (no shader, VM-friendly), static duck PNG as
  fallback. This also fixes the v0.1 bug where the wallpaper file was
  shipped but Plasma was never told to use it.
- **Desktop cube:** 4 virtual desktops — 1 Daily / 2 Lab / 3 Code /
  4 Chill — with the KWin Desktop Cube effect.
  `Ctrl+Alt+Left/Right` switches with cube rotation, `Meta+C` opens the
  cube, `Ctrl+F1..F4` jumps to a desktop, `Meta+W` is the overview.
- **Duck everywhere:** DuckSecOS SDDM login theme, duck user avatar,
  kickoff menu duck icon, hicolor icons, os-release logo, terminal
  banner, Plymouth boot splash, syslinux menu background, dark teal
  Breeze theme and floating panel with pager.
- Daily apps and selected security tools are unchanged from v0.1
  (Firefox, LibreOffice, VS Code, Dolphin, Konsole, VLC, GIMP, Python,
  Git, Docker; Nmap, Wireshark, Metasploit, SQLMap, Hydra, John,
  Hashcat, Aircrack-ng, Gobuster, Nikto, OWASP ZAP, tcpdump, netcat,
  socat, OpenVPN, WireGuard tools, KeePassXC, UFW). Burp Suite,
  Feroxbuster and Dirb remain optional AUR installs via
  `ducksec-optional-tools`. No jamming/deauthentication tools.

## Boot and live session

- UEFI (systemd-boot) and legacy BIOS (syslinux), plus a safe graphics
  (`nomodeset`) entry. Write with Rufus in **DD mode**, Ventoy, or `dd`
  on Linux; writing erases the USB drive.
- Live user `duck` with autologin and passwordless sudo **in the live
  session only**. Log out to see the DuckSecOS SDDM theme.
- Secure Boot: this ISO is not signed; disable Secure Boot if the USB
  does not start.

## Known limits

- No graphical installer yet: install with `archinstall` (Calamares is
  planned for v0.3). After installing, set a real password and remove
  live-session sudo/autologin, then `sudo pacman -Syu`.
- No persistence on a plain DD-written live USB: changes are lost on
  reboot (persistence helper planned for v0.3).
- NVIDIA proprietary driver not included (Nouveau open driver); very
  new/unusual hardware may need the `nomodeset` entry or extra drivers.
- Visual confirmation still pending on the target VM/hardware for the
  full desktop: cube rotation, SDDM login theme and animated wallpaper.
  The Plymouth splash (single duck) is verified; use
  FIRST-BOOT-CHECKLIST.md and report pass/fail per item.
- Security tools are for your own systems, local labs, CTFs and
  authorized bug-bounty scope only.
