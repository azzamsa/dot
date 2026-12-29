#!/usr/bin/env bash
set -euo pipefail

# ui
sudo dnf install -y bibata-cursor-theme nwg-look xcur2png qt6ct qt5ct
# sane break
sudo dnf copr enable -y allanchain/sane-break && sudo dnf install -y sane-break
# devs
cargo-binstall -y zellij bacon bob-nvim cargo-edit cargo-update digs \
  git-delta gitu jj-cli toor
sudo dnf install -y zed lazygit just
# language servers, linters, formatters
cargo-binstall -y dprint rumdl taplo-cli
# utils
cargo-binstall -y bilal dua-cli
sudo dnf install -y bottom steam-devices fastfetch wl-kbptr

# Fish Completions
mkdir -p ~/.config/fish/completions
atuin gen-completions --shell fish --out-dir ~/.config/fish/completions/
just --completions fish >~/.config/fish/completions/just.fish
rg --generate complete-fish >~/.config/fish/completions/rg.fish
bob complete fish >~/.config/fish/completions/bob.fish

# Flatpaks
flatpak install https://release.silverbullet.md/flatpak/silverbullet.flatpakref
# Core
flatpak install -y flathub io.github.kolunmi.Bazaar
# Productivity
flatpak install -y flathub \
  org.mozilla.thunderbirdcom.super_productivity.SuperProductivity \
  com.bilingify.readest com.calibre_ebook.calibre \
  com.github.IsmaelMartinez.teams_for_linux
# Entertaiment
flatpak install -y flathub \
  moe.kopuz.kopuz com.valvesoftware.Steam
# Utils
flatpak install -y flathub \
  org.gnome.TextEditor org.gnome.Calculator org.gnome.Loupe \
  com.dec05eba.gpu_screen_recorder \
  io.github.diegopvlk.Cine com.rafaelmardojai.Blanket
