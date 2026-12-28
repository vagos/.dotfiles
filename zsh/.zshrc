# Enable completion
autoload -Uz compinit
compinit
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey "^X^E" edit-command-line

# Enable history
HITSTSIZE=1000
SAVEHIST=1000
HISTFILE=$HOME/.cache/zsh/history
setopt INC_APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_VERIFY

# Prompt
PROMPT_ICON='🍌'
PROMPT_ARROW='$'
PROMPT_COLOR='blue'

[[ $(hostname) == "desktop" ]] && PROMPT_ICON='🦍'
[[ $(hostname) == "laptop" ]] && PROMPT_ICON='🐒'
[[ $(hostname) == *mac* ]] && PROMPT_ICON='🍎'

PROMPT="%F{$PROMPT_COLOR}[$(whoami)@$(hostname) %1~]$PROMPT_ARROW%f "

# Activate vim mode with <Escape>
set -o vi

# Some extra keybinds
bindkey -v

export GPG_TTY=$(tty)

# Aliases
alias sudo="sudo "
alias rg='rg --color=always'
alias ls='ls --color=auto'
alias mv='mv -i'
alias cp='cp -i'
alias lf='lfcd'
alias ll='ls -1'
alias tm='tmux'
alias lg='lazygit -ucd ~/.config/lazygit'
alias vim='nvim'
alias vi='vim' 
alias vr='nv-remote' # open file on remote instance
alias cat='bat -p -P'

alias buku='buku --np'
alias xclip='xclip -selection clipboard'

# Sourcing/Evaling
source <(fzf --zsh)
source "$HOME/.config/lf/lfcd.sh"
eval "$(zoxide init zsh)"
[ -f ~/.dircolors ] && eval "$(dircolors ~/.dircolors)"
