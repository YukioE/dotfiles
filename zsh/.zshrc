#
# ~/.zshrc
#

# If not running interactively, don't do anything
[[ -o interactive ]] || return

[[ "$(tty)" = "/dev/tty2" ]] && exec start-umbriel
[[ "$(tty)" = "/dev/tty3" ]] && exec dbus-run-session sway --unsupported-gpu

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

fpath=(/usr/share/zsh/site-functions $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
setopt AUTO_CD COMPLETE_IN_WORD

alias l='eza -a'
alias ll='eza -lah --git --icons'
alias grep='grep --color=auto'
alias v='nvim'
alias vv='f=$(fzf --preview "bat --color=always {}") && nvim "$f"'
alias ff='fastfetch'

PS1='%n@%m %1~ '

function y() {
	local tmp cwd
	tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}

eval "$(zoxide init zsh)"
source <(fzf --zsh)

ff
