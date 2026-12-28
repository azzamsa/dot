#!/usr/bin/env bash
set -euo pipefail

# Clean left-over from the Fedora Sway spin and its installer.
# - The spin marks `sway` as protected (/etc/dnf/protected.d/fedora-sway.conf),
# - clean_requirements_on_remove=False: remove only what is listed. Otherwise dnf also
#   drops "unused" deps such as flatpak, python3-dnf, openssl, udisks2, xdg-user-dirs.
# - anaconda-* / slitherer are the installer; anaconda-install-env-deps pulls in tmux.
sudo dnf remove -y --setopt=protected_packages= --setopt=clean_requirements_on_remove=False \
  firefox dunst foot rofi imv blueman network-manager-applet \
  sway sway-config-fedora sway-systemd swaybg swayidle swaylock waybar \
  sddm-wayland-sway grimshot kanshi wlr-randr wlsunset xdg-desktop-portal-wlr \
  anaconda-install-env-deps tmux \
  anaconda-live anaconda-webui anaconda-core anaconda-tui libreport-anaconda slitherer \
  python3-i3ipc lxqt-policykit liblxqt Thunar thunar-archive-plugin bluez-obexd

# Drop the Sway edition identity for the generic one (there is no Noctalia edition).
# This also removes /etc/dnf/protected.d/fedora-sway.conf.
# It only runs on a Sway install, so it can't replace another edition's identity.
# Run it after the installer removal: anaconda-webui needs a browser, and without
if rpm -q --quiet fedora-release-identity-sway; then
  sudo dnf 'do' -y --best --allowerasing --setopt=install_weak_deps=False \
    --action=remove fedora-release-sway fedora-release-identity-sway \
    --action=install fedora-release fedora-release-identity-basic
fi

# The installer's dependencies are now orphans, but autoremove would also take things
# still in use. Mark those as user-installed first so autoremove keeps them (and their deps):
# - flatpak*: Flatpak apps. flatpak-selinux / p11-kit-server are only conditional or weak
#   deps of flatpak, so autoremove wouldn't count them.
# - openssl (CLI), xdg-user-dirs (~/Downloads etc.), accountsservice (user accounts daemon).
sudo dnf mark user --skip-unavailable \
  flatpak flatpak-libs flatpak-selinux p11-kit-server openssl xdg-user-dirs accountsservice
# No -y: review the list before confirming.
sudo dnf autoremove
