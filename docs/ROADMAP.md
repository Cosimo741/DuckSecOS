# DuckSecOS Roadmap

## v0.1 — Prototype (done, 13 Dec 2026)
- Arch + KDE Plasma live ISO, UEFI/BIOS boot, safe graphics entry
- Daily apps and selected cybersecurity tools (official Arch repos)
- Public repository and presentation website

## v0.2 — Duck everywhere (done)
- Animated duck wallpaper with static fallback; fixes v0.1 wallpaper
  never being applied by Plasma
- 4 desktops (Daily / Lab / Code / Chill) with KWin cube switch
  (Ctrl+Alt+arrows, Meta+C, Ctrl+F1..F4)
- DuckSecOS SDDM theme, avatar, menu icon, boot splash, terminal banner

## v0.2.1 — Single-duck fix (done, 14 Dec 2026)
- Clean wallpaper background: QML draws duck + text exactly once
  (v0.2 doubled them). ISO hash in RELEASE-NOTES-v0.2.1.md.
- Still to confirm visually on target VM/hardware: cube rotation,
  SDDM login theme, animated wallpaper (FIRST-BOOT-CHECKLIST.md).
- Docs/help improvements after the ISO build are staged in the profile
  as v0.3-dev; they do not change the v0.2.1 ISO or its hash.

## v0.3 — Usable every day (next)
In this order; each item ships only when its check passes:

1. **SourceForge distribution** — create the `ducksecos` project under
   DuckSec's own account, upload ISO + `.sha256` + release notes,
   download it back and verify the hash matches, then link it from the
   website and README. No fake/placeholder download buttons before that.
2. **Graphical Calamares installer** — DuckSec branding, guided
   partitioning with clear erase/dual-boot warnings, user + real
   password creation, bootloader install, and removal of live-session
   autologin/passwordless sudo in the installed system.
   Check: install in a VM and on a spare disk, reboot into the
   installed system, cube/wallpaper/login still DuckSecOS.
3. **USB persistence** — first a tested Ventoy persistence guide/helper,
   then evaluate native archiso persistent overlay. Must warn that
   persistence is not encryption and a lost stick is readable.
   Check: reboot the live USB and files/settings survive.
4. **Guided updates** — a `duckupdate`-style helper: check Arch news
   first, offer a snapshot, run a full `pacman -Syu` (never partial),
   report what needs a reboot. No silent background upgrades.
5. **Snapshots** — pick btrfs + Snapper or Timeshift, snapshot before
   updates, and prove rollback actually boots. A snapshot that was
   never restored is a hope, not a backup; keep real backups too.

## v0.4 — DuckSec labs
- Built-in local security labs (authorized, offline-first)
- Simple software center
- More DuckSec artwork and themes

## Later
- Signed releases (incl. Secure Boot story) and update policy
- Wider hardware testing, community contributions
