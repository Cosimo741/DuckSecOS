Welcome to DuckSecOS
====================
Daily Linux plus selected cybersecurity lab tools, based on Arch Linux
with KDE Plasma. Made by DuckSec. The duck is everywhere now:
boot splash, login screen, menu icon, avatar and wallpaper.

Start here
----------
1. You are in the live session (user "duck", automatic login).
   Changes on a plain live USB are lost on reboot.
2. Open Konsole and type:  duckhelp
3. Try the cube (below), connect Wi-Fi, open Firefox.

Desktop cube: 4 desktops
------------------------
  1 Daily   browser, documents, everyday apps
  2 Lab     security tools and local labs
  3 Code    VS Code, Konsole, Git
  4 Chill   media and breaks
  Ctrl+Alt+Left/Right  switch desktop (cube rotates)
  Meta+C               open the 3D cube
  Ctrl+F1..F4          jump to a desktop
  Meta+W               overview

Wallpaper and login
-------------------
Animated wallpaper: rising bubbles, a bobbing duck (one duck, top
right) and a glow that follows the time of day. If animation cannot
run, a static duck wallpaper is used instead. Logging out shows the
DuckSecOS SDDM login theme with the duck avatar.

Install
-------
No graphical installer yet: Calamares is planned for v0.3. Today run
archinstall from Konsole, back up first and choose the disk carefully.
After installing, set a real password, remove the live-session
passwordless sudo/autologin, and update with: sudo pacman -Syu

Safety
------
Use security tools only on your own systems, local labs, CTFs, or
targets with explicit authorization / clear bug-bounty scope.
No jamming or deauthentication tools are included.
