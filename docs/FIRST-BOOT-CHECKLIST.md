# DuckSecOS First-Boot Checklist

Use this on the v0.2.1 ISO in a VM first, then on real hardware.
Mark each item pass/fail; a screenshot of any failure is gold.
Reference machine: Acer Aspire Go 15. DuckSecOS targets generic
x86_64 PCs. Live user: `duck` (autologin, live session only).

## Boot
- [ ] Boots from USB/ISO (UEFI or BIOS) to the KDE desktop
- [ ] Plymouth splash shows one duck, not doubled or cut off
- [ ] Safe graphics (`nomodeset`) entry boots if the normal one fails
- [ ] Secure Boot disabled if the USB does not start (ISO is unsigned)

## Login (SDDM)
- [ ] First boot logs in automatically as `duck`, no password prompt
- [ ] Log out: DuckSecOS login theme appears (duck, dark teal)
- [ ] Duck avatar is shown for user `duck`
- [ ] Logging back in returns to the desktop, panel and wallpaper intact
- [ ] Shutdown/reboot from the login screen works

## Wallpaper (single-duck check)
- [ ] Exactly ONE duck, top right, fully on screen (v0.2 doubled it)
- [ ] "DuckSecOS / made by DuckSec" appears once, not cut off at right
- [ ] Duck bobs gently and bubbles rise (animated plugin running)
- [ ] If animation cannot run, static duck wallpaper still shows once
- [ ] Wallpaper looks right at the real display resolution, no stretch

## Desktop cube
- [ ] Pager/panel shows 4 desktops: 1 Daily, 2 Lab, 3 Code, 4 Chill
- [ ] `Ctrl+Alt+Right` / `Ctrl+Alt+Left` switch with cube rotation
- [ ] `Meta+C` opens the 3D cube; clicking a face lands on it
- [ ] `Ctrl+F1`..`Ctrl+F4` jump straight to each desktop
- [ ] `Meta+W` overview opens and closes cleanly
- [ ] Windows stay on their desktop after switching away and back
- [ ] In a VM: if the cube does not rotate, note whether 3D
      acceleration is enabled before calling it a bug

## Daily use
- [ ] Wi-Fi networks visible and connection works
- [ ] Sound output and microphone work; Bluetooth pairing works
- [ ] Display resolution, brightness, touchpad/mouse, keyboard layout
- [ ] Battery indicator and suspend/resume work (laptops)
- [ ] Firefox, LibreOffice, VS Code, Dolphin and Konsole open
- [ ] `duckhelp` runs in Konsole and matches the shortcuts above
- [ ] Printer detected (optional)

## Install path (only on a disk you can erase)
- [ ] `archinstall` completes; installed system reboots on its own
- [ ] Real user password set; live autologin/passwordless sudo removed
- [ ] Updates work after installation: `sudo pacman -Syu`
- [ ] Cube, wallpaper and login theme survive the install + update

## Report template
```
Machine/VM:        ISO hash verified: yes/no
Boot: pass/fail    Login (SDDM): pass/fail
Wallpaper 1 duck: pass/fail    Cube Ctrl+Alt: pass/fail
Meta+C: pass/fail  Wi-Fi/audio: pass/fail
Notes + screenshot of any failure:
```
