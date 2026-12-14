# DuckSecOS v0.1 — Release Notes

DuckSecOS is a live Linux distribution based on Arch Linux, built for daily use
and cybersecurity learning. Made by DuckSec.

## What's inside

- **Desktop:** KDE Plasma (Wayland), SDDM autologin, dark color theme with
  teal accent, DuckSec circular logo wallpaper (top-right).
- **Daily use:** Firefox, LibreOffice, VS Code (`code`), Dolphin, Konsole,
  Kate, VLC, GIMP, Python + pip, Git, Docker + Docker Compose.
- **Cybersecurity (selected, official Arch repos):** Nmap, Wireshark, Metasploit,
  SQLMap, Hydra, John, Hashcat, Aircrack-ng, tcpdump, netcat, socat, Gobuster,
  Nikto, OWASP ZAP, OpenVPN, WireGuard tools, KeePassXC, UFW.
  Optional AUR tools (Burp Suite, Feroxbuster, Dirb) are NOT preinstalled;
  run `ducksec-optional-tools` for safe manual install guidance.
  Run `duckhelp` in a terminal for a quick overview.
- **Hardware support (generic x86_64):** linux-firmware (Wi-Fi/Bluetooth/GPU
  firmware), Intel + AMD microcode, Mesa (Intel/AMD/Nouveau Gallium drivers),
  Vulkan Intel/Radeon/Nouveau, Xorg drivers for AMD/Intel/Nouveau,
  SOF firmware for modern Intel audio, NetworkManager, BlueZ, PipeWire,
  CUPS printing.
- **Boot:** UEFI (systemd-boot) and legacy BIOS (syslinux), plus a
  `nomodeset` fallback entry for graphics problems.

## Requirements

- 64-bit x86_64 PC (Intel or AMD), UEFI or legacy BIOS.
- 4 GB RAM minimum, 8 GB recommended for the live session with KDE.
- USB stick 8 GB or larger (16 GB+ recommended). The ISO is about 4.2 GB.
- For installation: 30 GB+ free disk space recommended.

## Write the ISO to USB

The USB stick will be erased. Back up anything on it first.

- **Rufus (Windows):** select the ISO, choose your USB stick, and when asked
  use **DD mode**. This makes a bootable stick that Windows will not read as
  normal storage afterwards (reformat it to reuse it as storage).
- **Ventoy:** install Ventoy on the stick once, then copy the ISO file onto it
  like a normal file. Ventoy shows a boot menu; pick DuckSecOS. The stick
  stays readable for other files.
- **Linux:** `sudo dd if=ducksecos.iso of=/dev/sdX bs=4M status=progress`
  (replace sdX with your stick; double-check the device!).

## Boot it

1. Plug in the USB stick and power on.
2. Open the boot menu (often F12, F8, Esc or F2; Acer usually F12) and
   select the USB stick (UEFI entry if offered).
3. Choose **DuckSecOS Live**. If the screen stays black, reboot and choose
   **DuckSecOS Live (nomodeset)**.
4. The live session logs in automatically as user `duck` (sudo without
   password, live session only).

**Secure Boot:** this ISO is not signed for Secure Boot. If the stick does
not boot, disable Secure Boot in the firmware setup. This is normal for
small community distributions; re-enable it afterwards if you want.

## Install to disk (v0.1)

There is no graphical installer yet. From the live session open Konsole and
run `archinstall`, then choose your disk carefully. A graphical Calamares
installer is planned for v0.2. Installing will erase the chosen disk/partition:
back up first, and do not install on a disk you cannot afford to wipe.

## Known limits (v0.1)

- Live session changes are lost on reboot (no persistence yet; v0.2).
- No graphical installer yet (archinstall only; Calamares in v0.2).
- Secure Boot not supported (disable it to boot).
- NVIDIA proprietary driver not included; Nouveau open driver is used.
  Very new or unusual hardware (some Broadcom Wi-Fi, fingerprint readers,
  hybrid graphics quirks) may need extra drivers or the nomodeset entry.
- Security tools are for your own systems, local labs, CTFs and authorized
  bug-bounty scope only.

## Verify your download

Compare the SHA256 in `ducksecos.iso.sha256` with your file:
Windows PowerShell: `Get-FileHash .\ducksecos.iso -Algorithm SHA256`
Linux: `sha256sum ducksecos.iso`

## Boot test 2026-12-13 (QEMU, no KVM, TCG)
- UEFI systemd-boot menu: OK. BIOS isolinux: OK.
- Kernel + archiso initramfs mount the live squashfs and switch to the real systemd root: OK (no gpt-auto-root emergency when ISO is attached as CD-ROM; earlier emergency was a test-attach/timeout artifact).
- Graphical session reaches a black screen with cursor in QEMU software rendering up to 600s; KDE desktop not visually confirmed in VM. Real hardware test still required.
- Live user: `duck`, autologin, password `duck`, passwordless sudo in live session only.

SHA-256: `b9ab53881e36e2f3f72f9f7606ec3f7815e31bd4023e428c4934f6ab4771c42e`
