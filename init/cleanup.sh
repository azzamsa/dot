#!/usr/bin/env bash
set -euo pipefail

# Clean left-over from the Fedora Sway spin.
# - The spin marks `sway` as protected (/etc/dnf/protected.d/fedora-sway.conf),
# so clear it for this run.
# - Packages that aren't installed are only warned about, so this is safe on any base.
# - Keep wlroots (noctalia-greeter needs it) and bluez-obexd (Bluetooth file transfer).
sudo dnf remove -y --setopt=protected_packages= \
  firefox dunst foot rofi imv blueman network-manager-applet \
  sway sway-config-fedora sway-systemd swaybg swayidle swaylock waybar \
  sddm-wayland-sway grimshot kanshi wlr-randr wlsunset xdg-desktop-portal-wlr
