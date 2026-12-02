# We make this file as standalone as possible
# At the same time, keep it bash compatible

if ! type has 2>/dev/null | grep -q 'function'; then
	function has() {
		check="$1"
		command -v "$check" &> /dev/null
		return $?
	}
fi


###############################################################################
# 1. Setting sane default options for certain commands
###############################################################################
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias ip='ip --color=auto'


###############################################################################
# 2. Command replacements
###############################################################################
# Use exa over ls
if has exa; then
	alias ls='' && unalias ls
	function ls() {
		if [ $# -eq 0 ]; then
			exa --color=auto --icons=auto --sort=type
		else
			exa --color=auto --icons=auto "$@"
		fi
	}
fi

# Use bat over cat
if has bat; then
	alias cat="bat"
fi
if has batman; then
	alias man="batman"
fi


###############################################################################
# 3. Shorthands
###############################################################################
# /bin/open exists on MacOS but not Linux
if ! command -v open &>/dev/null; then
	alias open='xdg-open'
fi

# Copy and paste aliases
# (paste is the name of a standard Unix utility; use yank/put)
if has wl-copy; then
	alias yank='wl-copy'
	alias put='wl-paste'
elif has pbcopy; then
	alias yank='pbcopy'
	alias put='pbpaste'
fi

# Common aliases
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias reload="exec $SHELL -l"
alias pwdc='echo -n $(pwd) | yank'

# Find process by name
alias psg='ps aux | grep -v grep | grep -i'

# Check which process is using a port (TCP)
if has lsof; then
	port() { lsof -i ":$1"; }
elif has ss; then
	port() { ss -ltnp "sport = :$1"; }
fi

# ZSH's global aliases feature
if [ -n "${ZSH_VERSION-}" ]; then
	alias -g C="| yank"
	alias -g H='| head'
	alias -g L='| less'
	alias -g G='| grep'
	alias -g W='| wc -l'
	alias -g J='| jq .'
fi


###############################################################################
# 4. Useful functions
###############################################################################

function forever() {
	while true; do
		echo Retrying "$@"
		$@
		sleep 1
	done;
}

function retry() {
	exit_code=1
	while [[ $exit_code -ne 0 ]]; do
		echo Retrying "$@"
		$@
		exit_code=$?
		sleep 1
	done
}

function mergerequests() {
	commit1=$1
	commit2=$2
	git log --format=%B $commit1..$commit2 | awk '/See merge request/ {print "- " $4}'
}

function back() {
	nohup "$@" &> /dev/null &
}

###############################################################################
# 5. Custom / Advanced wrappers
###############################################################################

# My dotfiles: invoke dotsman editor
alias dots="$HOME/dotfiles/edit -here fzf"

# lf: make shell cd to folder (requires config in lfrc)
if has lf; then
	function lf() {
		local tmp="/tmp/LF_LAST_DIR_PATH"
		command lf "$@"
		if [ ! -f "$tmp" ]; then
			return
		fi

		local dir="$(cat "$tmp")"
		rm -f "$tmp"
		cd "$dir"
	}
fi

# git: nudge towards --force-with-lease
function git() {
	if [ "$1" = "push" ]; then
		local arg
		local -a args=(push)
		for arg in "${@:2}"; do
			case "$arg" in
				-fl)
					args+=(--force-with-lease)
					;;
				-f*|-[!-]*f*)
					echo "use -fl / --force-with-lease instead (or --force if you really mean it)" >&2
					return 1
					;;
				*)
					args+=("$arg")
					;;
			esac
		done
		set -- "${args[@]}"
	fi
	command git "$@"
}

# vim: set ts=4 sw=4:
