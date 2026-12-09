#!/usr/bin/env fish
# Snapshot selected files and application state before a fresh install.

set -l BACKUP_MOUNT /run/media/$USER/e2
set -l BACKUP_DIR $BACKUP_MOUNT/home-(date +%d-%b-%Y | string lower)

if not mountpoint -q "$BACKUP_MOUNT"
    echo "Backup drive is not mounted at $BACKUP_MOUNT" >&2
    exit 1
end

# Non-Reproducible data.
set -l paths \
    .config/autostart \
    .config/meta \
    .config/bilal \
    .config/noctalia \
    .config/umbriel \
    .config/luciole \
    .config/silverbullet \
    .config/yazi \
    .config/mimeapps.list \
    .local/share/fonts \
    .local/share/zoxide \
    .local/share/atuin \
    .local/share/flatpak/overrides \
    .var/app/org.gnome.World.PikaBackup/config \
    .var/app/com.calibre_ebook.calibre \
    .var/app/moe.kopuz.kopuz/config \
    .var/app/net.ankiweb.Anki/data \
    .face \
    .ssh \
    .gnupg \
    .dot \
    .bin \
    Pictures \
    Downloads

# Re-downloadable data that takes time to restore.
set -a paths \
    .ollama \
    .codex \
    .config/emacs \
    .config/vesktop \
    .local/share/mise \
    .local/share/rustup \
    .local/share/cargo \
    .local/share/icons \
    .local/share/zed \
    .local/share/gram \
    .local/share/claude \
    .local/share/flatpak \
    .local/share/nvim \
    .local/share/bob \
    .local/bin/appimages \
    .var/app/org.mozilla.thunderbird \
    .var/app/com.valvesoftware.Steam \
    .var/app/app.zen_browser.zen \
    .var/app/plus.silverbullet.desktop \
    .var/app/io.github.kolunmi.Bazaar \
    .var/app/com.github.IsmaelMartinez.teams_for_linux \
    .var/app/com.bilingify.readest \
    .var/app/com.super_productivity.SuperProductivity \
    .var/app/com.rafaelmardojai.Blanket \
    .var/app/io.github.flattool.Warehouse \
    .var/app/com.github.tchx84.Flatseal \
    .var/app/it.mijorus.gearlever \
    .var/app/io.ente.auth \
    .var/app/io.github.AllanChain.sane-break

# Paths are relative to $HOME so the directory structure is kept in the snapshot.
# Keep only paths that exist; rsync --files-from errors on missing entries.
function existing --argument-names base
    for path in $argv[2..]
        if test -e "$base/$path"
            echo $path
        else
            echo "Skipping missing $base/$path" >&2
        end
    end
end

mkdir -p "$BACKUP_DIR/root/etc"

# One rsync for all of $HOME. --files-from implies --relative but not --recursive.
existing $HOME $paths | rsync -a -r --info=progress2 --files-from=- "$HOME/" "$BACKUP_DIR/"

# Rootless Podman storage holds files owned by subuids. Copy it from inside the
# user namespace so they stay readable and keep their ownership for restore.
if test -d $HOME/.local/share/containers
    mkdir -p "$BACKUP_DIR/.local/share"
    podman unshare rsync -a --info=progress2 "$HOME/.local/share/containers" "$BACKUP_DIR/.local/share/"
end

# Preserve system configuration under root/etc in the snapshot.
existing /etc hosts wireguard | sudo rsync -a -r --info=progress2 --files-from=- /etc/ "$BACKUP_DIR/root/etc/"

