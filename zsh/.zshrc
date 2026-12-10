#
# ~/.zshrc
#

[[ "$(tty)" = "/dev/tty1" ]] && exec start-umbriel
[[ "$(tty)" = "/dev/tty2" ]] && exec dbus-run-session sway --unsupported-gpu

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
setopt COMPLETE_IN_WORD

alias l='eza -a'
alias ll='eza -lah --git --icons'
alias grep='grep --color=auto'
alias v='nvim'
alias vv='f=$(fzf --preview "bat --color=always {}") && nvim "$f"'
alias ff='fastfetch'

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
export FZF_DEFAULT_COMMAND='fd --type f --exclude .git --follow --hidden'
eval "$(starship init zsh)"

ff
