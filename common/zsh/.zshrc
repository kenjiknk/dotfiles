# powerlevel10k instant prompt — MUST stay at the top of the file.
# Put nothing above this that writes to the screen or asks for input.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#
# ~/.zshrc  —  oh-my-zsh
#

# PATH, EDITOR, VISUAL and BROWSER live in ~/.config/shell/env, read at login —
# not here: this file is read by interactive shells only, so nothing exported
# in it reaches the programs i3 starts.

export ZSH="$HOME/.oh-my-zsh"

# completion dump in the cache, not as ~/.zcompdump-* (omz reads this name)
ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${HOST}-${ZSH_VERSION}"
mkdir -p "${ZSH_COMPDUMP:h}"

ZSH_THEME="powerlevel10k/powerlevel10k"

# No shortcut plugins (alias sets, autosuggestions, fuzzy history): commands are
# typed in full, so they stick. zsh-syntax-highlighting MUST be last.
plugins=(
    colored-man-pages
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# --- history -----------------------------------------------------------------
# omz already sets HISTFILE, share_history, hist_ignore_dups/space and
# extended_history; this only raises what is kept on disk
SAVEHIST=50000
setopt HIST_REDUCE_BLANKS

# --- aliases -----------------------------------------------------------------
# Shared with bash; see ~/.config/shell/aliases. Sourced AFTER oh-my-zsh on
# purpose: it defines an `alias ls` of its own, and the last one wins.
[ -r "$HOME/.config/shell/aliases" ] && . "$HOME/.config/shell/aliases"

# --- powerlevel10k -----------------------------------------------------------
# run "p10k configure" to (re)generate; the file below stores those choices
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
