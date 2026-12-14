#
# XDG Base Dirs (where apps keep data, config, state and cache)
#
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

#
# Editors
#
export TERM=xterm-256color
export VISUAL=nvim
export EDITOR=nvim

#
# Private envs (not in git)
#
if [[ -r ~/.config/meta/env ]]; then
  source ~/.config/meta/env
fi

#
# PATH
#
# In zsh, the array $path and the string $PATH are linked:
# change one and the other follows.
#
# `typeset -U` keeps each entry once, so adding a dir twice does nothing.
# `(N)` after a dir drops it when it doesn't exist.
#
# _user_path is reused in .zshrc, to put these dirs back in front.
typeset -U path _user_path
_user_path=(
  ~/.local/bin(N)
  ~/.local/share/cargo/bin(N)
  ~/.local/bin/appimages(N)
  ~/.local/share/bob/nvim-bin(N) # nvim, installed by bob
)
path=($_user_path $path)

# Scripts and editors don't read .zshrc, where `mise activate` runs.
# Give them mise's tools through its shims instead.
if [[ ! -o interactive ]]; then
  path=(~/.local/share/mise/shims(N) $path)
fi

#
# Languages
#

# Cargo / Rust
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"

# Python
export IPYTHONDIR="$XDG_CONFIG_HOME/ipython"

# Golang
export GOPATH="$XDG_DATA_HOME/go"

# Node
export PNPM_HOME="$XDG_DATA_HOME/pnpm"

# Emacs
export EMACSDIR="$XDG_CONFIG_HOME/emacs"
export LSP_USE_PLISTS=true

#
# Apps
#
# Most of these move an app's files out of $HOME, into the XDG dirs.
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix'
export HELIX_RUNTIME=~/.config/helix/
export QT_QPA_PLATFORMTHEME=qt5ct
export ZDOTDIR=~/.config/zsh
export GNUPGHOME="$XDG_DATA_HOME/gnupg"
export GRIPHOME="$XDG_CONFIG_HOME/grip"
export SQLITE_HISTORY="$XDG_CACHE_HOME/sqlite_history"
export PSQL_HISTORY="$XDG_DATA_HOME/psql_history"
export WINEPREFIX="$XDG_DATA_HOME/wine"
export LESSHISTFILE="$XDG_STATE_HOME/less/history"
export CUDA_CACHE_PATH="$XDG_CACHE_HOME/nv"
export VIRTUALFISH_HOME="$XDG_DATA_HOME/virtualfish"
export TERMINFO="$XDG_DATA_HOME/terminfo"
export TERMINFO_DIRS="$XDG_DATA_HOME/terminfo"
