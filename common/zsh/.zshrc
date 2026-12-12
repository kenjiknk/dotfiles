#
# ~/.zshrc  —  plain zsh, no framework
#
# PATH, EDITOR, VISUAL and BROWSER live in ~/.config/shell/env, read at login —
# not here: this file is read by interactive shells only, so nothing exported
# in it reaches the programs i3 starts.
#
# No shortcut layers (alias sets, autosuggestions, fuzzy history): commands
# are typed in full, so they stick.

# --- history -----------------------------------------------------------------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY      # timestamps, the format the file already uses
setopt SHARE_HISTORY         # every open shell sees the others' commands
setopt HIST_IGNORE_DUPS      # no run of the same command
setopt HIST_IGNORE_SPACE     # a leading space keeps a command out
setopt HIST_REDUCE_BLANKS

# --- completion --------------------------------------------------------------
# zsh's own Tab completion; the dump goes to the cache, not to ~/.zcompdump.
autoload -Uz compinit
mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-$ZSH_VERSION"

# --- keys --------------------------------------------------------------------
# Emacs bindings (Ctrl+A, Ctrl+E, Ctrl+R...), plus Home, End and Delete, which
# zsh does not map by itself.
bindkey -e
bindkey '^[[H' beginning-of-line '^[[F' end-of-line '^[[3~' delete-char

# --- prompt ------------------------------------------------------------------
# Directory, git branch, and the prompt sign in red after a failed command.
# Colours are the terminal's ANSI ones, so they follow the desktop theme.
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats ' %F{magenta}%b%f'
precmd() { vcs_info }
setopt PROMPT_SUBST
PROMPT='%F{blue}%~%f${vcs_info_msg_0_} %(?.%F{green}.%F{red})%#%f '

# --- aliases -----------------------------------------------------------------
# Shared with bash; see ~/.config/shell/aliases.
[ -r "$HOME/.config/shell/aliases" ] && . "$HOME/.config/shell/aliases"

# --- syntax highlighting -----------------------------------------------------
# Must be the last thing sourced.
[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] &&
    . /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
