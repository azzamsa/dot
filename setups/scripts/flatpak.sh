#!/usr/bin/env bash

# Add Flathub repo if not exists
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Core
core=(
  app.zen_browser.zen
  com.brave.Browser
  com.github.tchx84.Flatseal
  dev.vencord.Vesktop
  io.github.flattool.Warehouse
  net.nokyan.Resources
  org.mozilla.thunderbird
)

# Code
code=(
  io.dbeaver.DBeaverCommunity
  org.gnome.meld
  org.sqlitebrowser.sqlitebrowser
)

# Utilities
utils=(
  com.bilingify.readest
  com.calibre_ebook.calibre
  com.dec05eba.gpu_screen_recorder
  com.github.IsmaelMartinez.teams_for_linux
  com.github.geigi.cozy
  com.github.johnfactotum.Foliate
  com.github.qarmin.czkawka
  com.github.unrud.VideoDownloader
  com.rafaelmardojai.Blanket
  com.saivert.pwvucontrol
  com.super_productivity.SuperProductivity
  com.valvesoftware.Steam
  de.haeckerfelix.Fragments
  io.ente.auth
  io.github.benjamimgois.goverlay
  io.github.diegopvlk.Cine
  io.github.htkhiem.Euphonica
  io.github.kolunmi.Bazaar
  io.github.nacho.mundi
  io.github.nokse22.Exhibit
  io.gitlab.metadatacleaner.metadatacleaner
  io.gitlab.news_flash.NewsFlash
  it.mijorus.gearlever
  it.mijorus.whisper
  lv.martinsz.millionaire
  moe.kopuz.kopuz
  net.ankiweb.Anki
  org.atheme.audacious
  org.audacityteam.Audacity
  org.freecad.FreeCAD
  org.gimp.GIMP
  org.gnome.Evolution
  org.gnome.Extensions
  org.gnome.Firmware
  org.gnome.Podcasts
  org.gnome.World.PikaBackup
  org.inkscape.Inkscape
  org.kde.kasts
  org.kde.kdenlive
  org.kde.okular
  org.kicad.KiCad
  org.localsend.localsend_app
  org.satty.Satty
  org.telegram.desktop
  org.torproject.torbrowser-launcher
  plus.silverbullet.desktop
  rocks.koreader.KOReader
  us.zoom.Zoom
)

# Combine selected tiers
pkgs=(
  "${core[@]}"
  "${code[@]}"
  "${utils[@]}"
)

# Install Flatpak apps
flatpak install -y flathub "${pkgs[@]}"
