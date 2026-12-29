#!/usr/bin/env fish

set fish_greeting # no greeting

# Force true-color support; otherwise, the Neovim Terminal inside Neovide
# (not the case with Neovim inside the Terminal) will use slightly different colors,
# which is sometimes annoying and hard to read. I've been having a hard time solving this issue,
# ranging from setting `vim.g.terminal_color_n` and other approaches.
# It turns out it's an issue with the Fish shell.
# All credits due to @fredizzimo (Neovide maintainer) for finding this solution.
set -g fish_term24bit 1

# Shorten terminal title
# Used by Zellij pane/tab titles.
function fish_title
    set -l max 10
    set -l title (status current-command)
    if test "$title" = fish
        set title (basename $PWD)
    end
    string shorten --max $max -- $title
end

#
# Bindings
#
bind \cH backward-kill-word

#
# Aliases
#

alias .. 'cd ..'
alias ... 'cd ../..'

# I don’t want to replace my commands each time I move to a different Linux distro.
alias in 'sudo dnf install'
alias out 'sudo dnf remove'

alias cin "cargo binstall -q --no-confirm --no-symlinks --secure"
alias cout "cargo remove"

alias g git # old habits die hard
alias r 'mise run' # runner
alias f nyazi # file
alias rr root
alias x scratch

#
# Apps
#

# some apps is installed via mise.
# it has to start early to sets up PATH
if status is-interactive
    mise activate fish | source
else
    mise activate fish --shims | source
end

# Before atuin: its init starts the daemon, which needs CLAUDE_CONFIG_DIR and CODEX_HOME
# to find the agents' threads.
source ~/.config/fish/exports.fish

# After exports, as it expands to the real editor name.
abbr -a e $EDITOR

starship init fish | source
# z is too far to reach
zoxide init --cmd j fish | source
atuin init fish | source

# jj util completion fish | source

if test -f ~/.local/share/cargo/env.fish
    source ~/.local/share/cargo/env.fish
end
if test -f ~/.goup/env
    source ~/.goup/env
end

#
# Functions
#

#
# ls
function l
    eza --icons --git $argv
end

function ls
    l $argv
end

function la
    eza --icons --git --all --octal-permissions --long $argv
end

function tree
    eza --icons --tree $argv
end

# Changing working directory when exiting Yazi
# https://yazi-rs.github.io/docs/quick-start/#changing-working-directory-when-exiting-yazi
function nyazi
    set tmp (mktemp -t "yazi-cwd.XXXXX")
    yazi $argv --cwd-file="$tmp"
    if set cwd (cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        cd "$cwd"
    end
    rm -f -- "$tmp"
end

#
# toor
function root
    set project_root (toor 2>/dev/null)

    if test -n "$project_root"
        # If successful, change to the project root directory
        cd "$project_root"
        echo "Changed to project root: $project_root"
    else
        echo "Project root not found. I dont' go anywhere 📍"
    end
end

#
# Create and cd to new dir
function mkcd
    mkdir -p "$argv[1]"; and cd "$argv[1]"
end

#
# Clone any repo then cd into it.
function gcl
    if test (count $argv) -ne 1
        echo "Usage: gcl <repository-url>"
        return 1
    end

    set repo_url $argv[1]
    set repo_name (basename $repo_url)

    git clone --depth 1 $repo_url
    cd $repo_name
end

# Shorten jjui PATH
# jjui builds file paths from the logical $PWD, so inside a symlinked repo
# (e.g. ~/notes) they become `../../../run/media/...`.
function jjui
    env PWD=(pwd -P) jjui $argv
end

#
# Scratch
function scratch
    $EDITOR $HOME/.local/share/meta/scratch.md
end

#
# Theme
#

set -g theme ef_dark
source ~/.config/fish/colors.fish

# Syntax Highlighting Colors
# See https://fishshell.com/docs/current/interactive.html#syntax-highlighting-variables

# The colors below are kept across theme.
set -g fish_color_normal $foreground
set -g fish_color_comment $comment
set -g fish_color_redirection $foreground
set -g fish_color_selection --background=$selection
set -g fish_color_search_match --background=$selection
set -g fish_pager_color_completion $foreground
set -g fish_pager_color_description $comment
set -g fish_pager_color_selected_background --background=$selection
set -g fish_pager_color_progress $comment

set -g fish_color_command $cyan
set -g fish_color_keyword $pink
set -g fish_color_quote $yellow
set -g fish_color_end $orange
set -g fish_color_error $red
set -g fish_color_option $pink
set -g fish_color_param $purple
set -g fish_color_operator $green
set -g fish_color_escape $pink
set -g fish_color_autosuggestion $comment

# Completion Pager Colors
set -g fish_pager_color_prefix $cyan
