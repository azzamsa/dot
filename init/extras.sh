#!/usr/bin/env bash
set -euo pipefail

# qt
sudo dnf install -y qt6ct qt5ct
# sane break
sudo dnf copr enable -y allanchain/sane-break && sudo dnf install -y sane-break
# more tools
cargo-binstall bacon
sudo dnf install -y zed lazygit just bottom nomacs steam-devices fastfetch wl-kbptr

# Fish Completions
mkdir -p ~/.config/fish/completions
atuin gen-completions --shell fish --out-dir ~/.config/fish/completions/
just --completions fish >~/.config/fish/completions/just.fish
rg --generate complete-fish >~/.config/fish/completions/rg.fish
bob complete fish >~/.config/fish/completions/bob.fish

# Flatpaks
flatpak install https://release.silverbullet.md/flatpak/silverbullet.flatpakref
flatpak install -y flathub \
    org.gnome.TextEditor \
    org.mozilla.thunderbird moe.kopuz.kopuz com.super_productivity.SuperProductivity \
    io.github.kolunmi.Bazaar

flatpak install -y flathub \
    com.bilingify.readest com.calibre_ebook.calibre com.dec05eba.gpu_screen_recorder \
    com.github.IsmaelMartinez.teams_for_linux io.github.diegopvlk.Cine com.rafaelmardojai.Blanket \
    com.valvesoftware.Steam
