# ~/.config/zsh/.zshrc
#
# Zsh reads this file for interactive shells only (a terminal you type in).
# Environment variables and PATH live in .zshenv, which every zsh reads first.
#
# Sections:
#   Options · History · Completion · Keys · Aliases · Functions · Tools · Theme

#
# Options
#

setopt AUTO_CD              # type a dir name to cd into it
setopt INTERACTIVE_COMMENTS # allow `# comments` on the command line

#
# History
#
# atuin keeps the searchable history (Ctrl+R).
# This is zsh's own copy, used by autosuggestions.

HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=1000000   # lines kept in memory
SAVEHIST=$HISTSIZE # lines saved to HISTFILE
mkdir -p "$XDG_STATE_HOME/zsh"

setopt EXTENDED_HISTORY  # save when each command ran
setopt HIST_IGNORE_DUPS  # skip a command that repeats the previous one
setopt HIST_IGNORE_SPACE # skip commands that start with a space
setopt SHARE_HISTORY     # share history between open terminals

#
# Completion
#

mkdir -p "$XDG_CACHE_HOME/zsh"
autoload -Uz compinit
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump" # cache file, kept out of $HOME

# Case-insensitive: `cd doc<Tab>` also finds `Documents`
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

#
# Keys
#

bindkey -e                     # emacs keys (Ctrl+A, Ctrl+E, ...), like fish
bindkey '^H' backward-kill-word # Ctrl+Backspace deletes a word, like fish

#
# Aliases
#

alias ..='cd ..'
alias ...='cd ../..'

alias c=clear
alias g=git
alias e=nvim

# The trailing space makes zsh expand the next word as an alias too,
# so `sudo e file` runs `sudo nvim file`.
alias sudo='sudo '

# I don’t want to replace my commands each time I move to a different Linux distro.
alias in='sudo dnf install'
alias out='sudo dnf remove'

alias cin='cargo binstall --no-confirm --no-symlinks --secure'
alias cout='cargo remove'

alias r='mise run' # runner
alias f=nyazi      # file manager (function below)
alias rr=root      # go to project root (function below)
alias x=scratch    # scratch notes (function below)

# ls → eza
alias l='eza --icons --git'
alias ls=l
alias la='eza --icons --git --all --octal-permissions --long'
alias tree='eza --icons --tree'

#
# Functions
#
# `local` keeps a variable inside the function.
# "$1" is the first argument, "$@" is all of them, $# is how many.

# Open yazi, and when you quit, cd to the dir you were in inside yazi.
# https://yazi-rs.github.io/docs/quick-start/#changing-working-directory-when-exiting-yazi
nyazi() {
  local tmp cwd
  tmp=$(mktemp -t yazi-cwd.XXXXX)
  yazi "$@" --cwd-file="$tmp"

  cwd=$(cat -- "$tmp")
  if [[ -n $cwd && $cwd != $PWD ]]; then
    cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# cd to the project root (found by `toor`).
root() {
  local project_root
  project_root=$(toor 2>/dev/null)

  if [[ -n $project_root ]]; then
    cd -- "$project_root"
    echo "Changed to project root: $project_root"
  else
    echo "Project root not found. I don't go anywhere 📍"
  fi
}

# Make a dir (and its parents), then cd into it.
mkcd() {
  mkdir -p -- "$1" && cd -- "$1"
}

# Clone a repo, then cd into it.
gcl() {
  if (( $# != 1 )); then
    echo "Usage: gcl <repository-url>"
    return 1
  fi

  local url=$1
  local name=${url:t}   # :t = last part of the path (like basename)
  name=${name%.git}     # drop a trailing ".git"

  git clone --depth 1 "$url" && cd -- "$name"
}

# Open my scratch notes.
scratch() {
  $EDITOR ~/.local/share/meta/scratch.md
}

#
# Tools
#

# Login shells run /etc/profile after .zshenv, and its nix script
# adds dirs to the front of PATH. Put our dirs (from .zshenv) back in front.
path=($_user_path $path)

# mise first: some of the tools below are installed by it.
eval "$(mise activate zsh)"
eval "$(starship init zsh)"        # prompt
eval "$(zoxide init --cmd j zsh)"  # `j <dir>` jumps to a dir (z is too far to reach)

# Fish-like suggestions, in this order: atuin history, zsh history, completions.
# Must be set before `atuin init`, which adds "atuin" to the front of the list.
# Keys: Right arrow / Ctrl+F accepts the suggestion, Alt+F accepts one word.
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
eval "$(atuin init zsh)" # Ctrl+R and Up arrow search history

#
# Theme
#
# Plugins come from Fedora packages:
#   sudo dnf install zsh-autosuggestions zsh-syntax-highlighting

theme=tokyo_moon
source "$ZDOTDIR/colors.zsh" # sets $red, $green, $cyan, ... for $theme

# Autosuggestions (the grey text after the cursor)
autosuggest_plugin=/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
if [[ -r $autosuggest_plugin ]]; then
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=$comment"
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=100 # no suggestions for very long lines
  source "$autosuggest_plugin"
fi
unset autosuggest_plugin

# Syntax highlighting, using the same colors as fish (see fish's config.fish).
# Must be loaded last, after everything that changes key bindings.
highlight_plugin=/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
if [[ -r $highlight_plugin ]]; then
  source "$highlight_plugin"
  typeset -A ZSH_HIGHLIGHT_STYLES # a key → value table

  # Commands: `ls`, `cd`, aliases, functions, ...
  for kind in command builtin alias function precommand hashed-command \
              suffix-alias global-alias autodirectory arg0; do
    ZSH_HIGHLIGHT_STYLES[$kind]="fg=$cyan"
  done
  unset kind

  # Arguments and paths
  ZSH_HIGHLIGHT_STYLES[default]="fg=$purple"
  ZSH_HIGHLIGHT_STYLES[path]="fg=$purple,underline"

  # Mistakes: a command that doesn't exist
  ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=$red"

  # Keywords: if, for, while, ...
  ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=$pink"

  # Options: -v, --verbose
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=$pink"
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=$pink"

  # Quoted text: 'a', "a", $'a'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=$yellow"
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=$yellow"
  ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]="fg=$yellow"

  # Things expanded inside text: `cmd`, "$var", "\n"
  ZSH_HIGHLIGHT_STYLES[back-quoted-argument]="fg=$pink"
  ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=$pink"
  ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=$pink"
  ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=$pink"

  # Separators: ; && || |
  ZSH_HIGHLIGHT_STYLES[commandseparator]="fg=$orange"

  # Operators: * ? (globs) and !! (history)
  ZSH_HIGHLIGHT_STYLES[globbing]="fg=$green"
  ZSH_HIGHLIGHT_STYLES[history-expansion]="fg=$green"

  # Others
  ZSH_HIGHLIGHT_STYLES[redirection]="none" # > <
  ZSH_HIGHLIGHT_STYLES[comment]="fg=$comment"
fi
unset highlight_plugin
