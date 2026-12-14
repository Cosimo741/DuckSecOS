# DuckSecOS

DuckSecOS is a prototype Linux distribution based on Arch Linux, designed for daily computing plus selected cybersecurity lab tools. It uses KDE Plasma, SDDM, NetworkManager, Bluetooth, PipeWire audio and CUPS printing.

Design: modern colorful KDE Plasma desktop (elegant dark theme with teal/blue-violet accents). Only the logo is circular, placed at the top right of the wallpaper: a rubber duck inside a circle with "DuckSecOS / made by DuckSec" beside it. All visible text is in English.

## Included software

Daily: Firefox, LibreOffice, VS Code (`code`), Dolphin, Konsole, VLC, GIMP, Python, Git, Docker.

Cybersecurity (selected, official Arch repositories): Nmap, Wireshark, Metasploit, SQLMap, Hydra, John, Hashcat, Aircrack-ng, tcpdump, netcat, socat, Gobuster, Nikto, OWASP ZAP, OpenVPN, WireGuard tools, KeePassXC, UFW.

Not included from AUR by default: Burp Suite, Feroxbuster and Dirb are not in the official Arch repositories. Run `ducksec-optional-tools` in the live system for safe, manual AUR instructions. Review every PKGBUILD before building.

No jamming or deauthentication tools are included.

## Build the ISO

On an Arch Linux host:

```bash
sudo pacman -S archiso
./build.sh
```

The ISO is written to `out/`. A container alternative is documented in `build-docker.sh`; review it before running because mkarchiso needs privileged mode and downloads the official Arch image and packages.

## Write to USB

- Rufus on Windows: select the ISO and write in **DD mode**. The USB drive is erased.
- Ventoy: install Ventoy once (erases the drive), then copy the ISO onto it as a file.
- Linux: `sudo dd if=ducksecos-*.iso of=/dev/sdX bs=4M status=progress oflag=sync` — replace `/dev/sdX` with the USB device. Double-check the device: dd erases it.

Boot from the USB drive using the firmware boot menu (often F12, F8, Esc or F2). Disable Secure Boot if the live system does not start.

## Live session and installation

The live user is `duck` with autologin and passwordless sudo **in the live session only**. This is standard for a live medium and must not be kept after installation. Phase 1 installation uses `archinstall` from a terminal; a graphical Calamares installer is planned for phase 2. After installing, create a real user password, remove live sudo rules, enable disk encryption if desired, and update with `sudo pacman -Syu`.

Persistence: a plain DD-written live USB does not save changes. Use Ventoy with a persistence file, install DuckSecOS to a USB SSD, or install to the internal disk for a permanent system.

## Safety and authorized use

Use cybersecurity tools only on your own systems, local labs, CTFs, and targets with explicit authorization or a clear bug-bounty scope. DuckSecOS is a learning and daily-use system, not a tool for attacking other people.

## Status

Prototype profile: complete Archiso profile, KDE Plasma desktop, branding, boot entries for UEFI and BIOS, selected packages. Still needed: ISO build verification on an Arch host or privileged container, hardware testing, graphical Calamares installer, package-size trimming, signed releases and update policy.
