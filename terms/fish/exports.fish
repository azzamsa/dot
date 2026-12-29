#!/usr/bin/env fish

# XDG Base Dirs
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_STATE_HOME "$HOME/.local/state"
set -gx XDG_CACHE_HOME "$HOME/.cache"

# History
set -gx HISTFILE "$XDG_STATE_HOME/fish/history"
set -gx HISTSIZE 100000
set -gx HISTFILESIZE 100000

# Editors
set -gx TERM xterm-256color
# The only place to change the default editor.
set -gx EDITOR ms
set -gx VISUAL $EDITOR

#
# Private envs
if test -f ~/.config/meta/env.fish
    source ~/.config/meta/env.fish
end

#
# Paths
fish_add_path ~/.local/bin

# Nvim
fish_add_path ~/.local/share/bob/nvim-bin

# Cargo / Rust
fish_add_path ~/.local/share/cargo/bin
set -gx CARGO_HOME "$XDG_DATA_HOME/cargo"
set -gx RUSTUP_HOME "$XDG_DATA_HOME/rustup"

# npm
set -gx NPM_CONFIG_CACHE "$XDG_CACHE_HOME/npm"

# Apps
# Qt5 and Qt6 apps each need their own theme tool.
set -gx QT_QPA_PLATFORMTHEME qt6ct
set -gx QT_QPA_PLATFORMTHEME_QT6 qt6ct

# GnuPG
set -gx GNUPGHOME "$XDG_DATA_HOME/gnupg"

# Codex / Claude Code
# Only once the data has been moved, so they never start from an empty folder.
test -d "$XDG_CONFIG_HOME/codex"; and set -gx CODEX_HOME "$XDG_CONFIG_HOME/codex"
test -d "$XDG_CONFIG_HOME/claude"; and set -gx CLAUDE_CONFIG_DIR "$XDG_CONFIG_HOME/claude"
# Claude Code's long task-summary titles crowd Zellij's pane frames and tabs.
set -gx CLAUDE_CODE_DISABLE_TERMINAL_TITLE 1

# Atuin
# Its home defaults to ~/.atuin; data_dir and [logs] in its config.toml cover the rest.
set -gx ATUIN_HOME "$XDG_CONFIG_HOME/atuin"
