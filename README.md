# DuckSecOS

**DuckSecOS by DuckSec** is a Linux distribution based on Arch Linux for everyday computing and selected cybersecurity lab work. It ships a modern, colorful KDE Plasma desktop, daily applications, and a focused set of security tools from the official Arch repositories — without turning the system into a 600-tool toolbox.

![DuckSecOS wallpaper](ducksecos-profile/airootfs/usr/share/backgrounds/ducksecos/ducksecos-wallpaper.svg)

## Status

DuckSecOS v0.2.2 ("the cube actually rotates") was built on 14 December 2026 (about 4.2 GB). It boots on UEFI and legacy BIOS systems and includes a safe graphics (`nomodeset`) boot entry. Hardware testing is still limited, so keep Windows or another working system available while trying it. See [docs/RELEASE-NOTES-v0.2.2.md](docs/RELEASE-NOTES-v0.2.2.md) and [docs/FIRST-BOOT-CHECKLIST.md](docs/FIRST-BOOT-CHECKLIST.md).

SHA-256 of the v0.2.2 ISO:

```text
f44ae14819bfed33c1a7dfa780746c18b9eaf508affbaf99bbd677adf2548be6  ducksecos-2026.12.14-v022-x86_64.iso
```

Custom duckcube KWin effect: Ctrl+Alt+Left/Right rotates between desktops, Meta+C opens the interactive cube.

## What's inside

### Daily use
- KDE Plasma desktop, DuckSecOS SDDM login theme, Dolphin, Konsole, Kate, Ark, Spectacle, Okular
- Animated duck wallpaper (static fallback), 4 desktops (Daily / Lab / Code / Chill) with KWin cube switch: `Ctrl+Alt+Left/Right`, `Meta+C`, `Ctrl+F1..F4`
- Firefox, LibreOffice, VS Code (`code`), VLC, GIMP
- Python, Git, Docker and Docker Compose
- NetworkManager, Bluetooth, PipeWire audio, CUPS printing

### Cybersecurity (selected, official Arch packages)
- Nmap, Wireshark, Metasploit, SQLMap, Hydra
- John, Hashcat, Aircrack-ng, Gobuster, Nikto, OWASP ZAP
- tcpdump, netcat, socat, OpenVPN, WireGuard tools
- KeePassXC and UFW firewall
- `duckhelp` quick guide in the live system

Burp Suite, Feroxbuster and Dirb are AUR packages, so they are not preinstalled. Run `ducksec-optional-tools` in the live system for manual AUR instructions and always review a PKGBUILD before building it. No jamming or deauthentication tools are included.

Use security tools only on your own systems, local labs, CTFs, and targets with explicit authorization or a clear bug-bounty scope.

## Requirements

- 64-bit x86_64 PC (UEFI or legacy BIOS)
- 4 GB RAM minimum, 8 GB recommended
- USB drive of at least 8 GB for the live ISO
- 30 GB or more of disk space for an installed system
- Internet connection for updates and optional packages

DuckSecOS is designed to run on generic PCs, not only on the developer's Acer Aspire Go 15. It includes `linux-firmware`, Intel and AMD microcode, Mesa graphics, Intel/AMD/Nouveau drivers and common Wi-Fi/Bluetooth firmware. No Linux distribution can honestly guarantee every PC: unusual Wi-Fi chips, Secure Boot policies or very new hardware may need an extra step.

## Download

The v0.2.2 ISO is about 4.2 GB. Public hosting is not live yet: SourceForge distribution is the first v0.3 task, and the download link will be published here and on the website only after the uploaded file's hash is verified. Always verify the SHA-256 checksum before writing the image to USB.

## Write the ISO to USB

Writing an ISO erases the USB drive. Back up anything important first.

- **Windows / Rufus:** select the ISO and write in **DD mode**.
- **Ventoy:** install Ventoy once (erases the drive), then copy the ISO onto it as a file.
- **Linux:** `sudo dd if=ducksecos.iso of=/dev/sdX bs=4M status=progress oflag=sync` — replace `/dev/sdX` with the USB device and double-check it before pressing Enter.

Boot from USB using the firmware boot menu (often F12, F8, Esc or F2). If the live system does not start, disable Secure Boot or choose the safe graphics entry.

## Live session and installation

The live user is `duck` with autologin and passwordless sudo **in the live session only**. That is standard for a live medium and must not be kept after installation.

Phase 1 installation uses `archinstall` from a terminal. A graphical Calamares installer is planned for v0.3. After installing:

1. Create a real user password.
2. Remove live-session sudo rules.
3. Enable disk encryption if desired.
4. Update with `sudo pacman -Syu`.

A plain DD-written live USB does not save changes. Use Ventoy persistence, install DuckSecOS on a USB SSD, or install it on the internal disk for a permanent system. Dual boot is recommended while DuckSecOS is young.

## Build it yourself

On Arch Linux:

```bash
sudo pacman -S archiso librsvg
./build.sh
```

`build.sh` first runs `prepare-profile.sh`, which recreates the systemd service symlinks and renders the wallpaper PNG from the included SVG. The ISO is written to `out/`.

A container alternative is in `build-docker.sh`. Review it before running: mkarchiso needs privileged mode and downloads the official Arch image and packages.

## Repository layout

- `ducksecos-profile/` — Archiso profile: packages, boot entries, live filesystem overlay, branding
- `prepare-profile.sh` — recreates symlinks and wallpaper PNG before a build
- `build.sh` — build on an Arch host
- `build-docker.sh` — build in a privileged Arch container
- `docs/` — release notes, first-boot checklist and roadmap
- `website/` — presentation website source

The ISO binary is not stored in Git.

## Roadmap

- v0.3: SourceForge distribution, graphical Calamares installer, USB persistence, guided updates, snapshots
- v0.4: built-in local security labs, simple software center
- Signed releases and a public update policy
- More hardware testing

See [docs/ROADMAP.md](docs/ROADMAP.md).

## Licenses and trademarks

DuckSecOS is an independent project by DuckSec. It is based on Arch Linux but is not affiliated with or endorsed by the Arch Linux project. Arch Linux and its logo are trademarks of the Arch Linux project; this repository does not use Arch branding as its own identity. All included software remains under its own upstream license (GPL, MIT, Apache, MPL and others). Review the license of each package before redistributing modified builds.

No license has been chosen yet for the original DuckSecOS profile files and artwork in this repository, so default copyright applies until DuckSec adds one.
