#!/usr/bin/env bash
set -euo pipefail

# Clean left-over
sudo dnf remove -y firefox dunst foot rofi imv
sudo dnf remove -y blueman network-manager-applet
