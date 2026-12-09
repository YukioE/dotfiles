#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

[ "$(tty)" = "/dev/tty2" ] && exec start-umbriel
[ "$(tty)" = "/dev/tty3" ] && exec dbus-run-session sway --unsupported-gpu

alias l='eza -a'
alias ll='eza -lah --git --icons'
alias grep='grep --color=auto'
alias v='nvim'
alias ff='fastfetch'
alias vf='f=$(fzf --preview "bat --color=always {}") && nvim "$f"'
PS1='[\u@\h \W]\$ '

ff
bind 'set completion-ignore-case on'

function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

eval "$(zoxide init bash)"
eval "$(fzf --bash)"
