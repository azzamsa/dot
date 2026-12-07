#!/usr/bin/env fish
# Snapshot selected files and application state before a fresh install.

set -l BACKUP_MOUNT /run/media/$USER/e2
set -l BACKUP_DIR $BACKUP_MOUNT/home-(date +%d-%b-%Y | string lower)

if not mountpoint -q "$BACKUP_MOUNT"
    echo "Backup drive is not mounted at $BACKUP_MOUNT" >&2
    exit 1
end

# Paths are relative to $HOME so the directory structure is kept in the snapshot.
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
set -a paths .ollama .local/share/mise .var/app/org.mozilla.thunderbird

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

# Preserve system configuration under root/etc in the snapshot.
existing /etc hosts wireguard | sudo rsync -a -r --info=progress2 --files-from=- /etc/ "$BACKUP_DIR/root/etc/"

