#!/usr/bin/env bash
set -euo pipefail

# Ask for the sudo password up front
sudo -v
while true; do
    sudo -n true
    sleep 60
    kill -0 "$$" || exit
done 2>/dev/null &

# Respect XDG
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"

export PATH=~/.local/bin:$PATH
export PATH=~/.local/share/cargo/bin:~/.cargo/bin:$PATH

# Enable fastestmirror + bump parallel downloads
sudo dnf config-manager setopt fastestmirror=True max_parallel_downloads=10

# Upgrade the OS
sudo dnf update -y
sudo dnf install -y --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release

# Core packages
sudo dnf install -y mise fish starship zoxide eza
mise dot apply --force

# Use binstall to avoids local compilation in Mise.
sudo dnf install -y clang mold openssl-devel cargo-binstall

curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
rustup component add rust-analyzer

# Install more packages
cargo binstall cargo-binstall

cargo-binstall atuin
sudo dnf install -y kitty ghostty bat yazi fd-find ripgrep
sudo dnf install -y nano nvim emacs

# Window Manager
sudo dnf install -y noctalia umbriel-nightly noctalia-greeter luciole-nightly \
    NetworkManager-tui nwg-look

# Flatpaks
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

flatpak install -y flathub app.zen_browser.zen \
    com.github.tchx84.Flatseal io.github.flattool.Warehouse io.ente.auth \
    it.mijorus.gearlever org.gnome.World.PikaBackup

# Clean left-over
sudo dnf remove -y firefox dunst foot rofi
sudo dnf remove -y blueman network-manager-applet --exclude=bluez-obexd

# Set fish as the default shell
if [ "$SHELL" != /usr/bin/fish ]; then
    sudo chsh -s /usr/bin/fish "$USER"
fi
