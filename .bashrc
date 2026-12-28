#!/bin/bash
# ~/.bashrc
# by Miika Nissi, https://miikanissi.com, https://github.com/miikanissi

# disable ctrl-s and ctrl-q
[[ $- == *i* ]] && stty -ixon
# enable bash completion in interactive shells
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    . /etc/bash_completion
fi

# don't put duplicate lines or lines starting with space in the history.
HISTCONTROL=ignoreboth
# history size
HISTSIZE=10000
HISTFILESIZE=20000

# append to the history file, don't overwrite it
shopt -s histappend
# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize
# cd by just typing a dir name
shopt -s autocd
# vi mode in bash
set -o vi

# prompt
PS1='\[\e[34m\][\[\e[0m\]\u\[\e[34m\]@\[\e[0m\]\h\[\e[34m\]: \[\e[31;1m\]\w\[\e[0;34m\]]\[\e[0m\]\$ '
PROMPT_DIRTRIM=2
# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# binds
bind -x '"\C-l":clear'
bind 'set bell-style none'

# color man pages
man() {
    env \
        LESS_TERMCAP_mb="$(printf "\e[1;31m")" \
        LESS_TERMCAP_md="$(printf "\e[1;31m")" \
        LESS_TERMCAP_me="$(printf "\e[0m")" \
        LESS_TERMCAP_se="$(printf "\e[0m")" \
        LESS_TERMCAP_so="$(printf "\e[1;44;30m")" \
        LESS_TERMCAP_ue="$(printf "\e[0m")" \
        LESS_TERMCAP_us="$(printf "\e[1;32m")" \
        man "$@"
}

### aliases ###
# navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
# colors to commands
alias ll='ls --color=auto -lbAFhN'
alias ls='ls --color=auto --group-directories-first -hN'
alias la='ls --color=auto -A'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias diff='diff --color=auto'
# verbosity
alias cp='cp -vi'
alias mv='mv -vi'
alias rm='rm -v'
alias mkdir='mkdir -pv'
alias df='df -h'
# git
alias gps='git push'
alias gpl='git pull'
alias gc='git commit'
alias ga='git add'
# git status with the repo root and origin on top
gs() {
    local top url
    top=$(git rev-parse --show-toplevel) || return
    url=$(git remote get-url origin 2>/dev/null)
    top=${top/#$HOME/\~}
    printf '\033[1m%s\033[0m  \033[2m%s\033[0m\n' "$top" "${url:-no remote}"
    git status "$@"
}
alias gd='git diff'
alias gds='git diff --stat --color'
alias gl='git log --pretty="format:%C(yellow)%h %Cred%ar %Cblue%an%Cgreen%d %Creset%s" --graph --date=short'
alias dotfiles='git --git-dir=$HOME/dotfiles/ --work-tree=$HOME'
alias pullall='find . -mindepth 1 -maxdepth 1 -type d -print -exec git -C {} pull \;' # gitpull all subdirectories
# others
alias python='python3'
alias cat='batcat'
alias bat='batcat'
alias psg='\ps -e --forest | grep' # grep for a running process
alias yt='yt-dlp --add-metadata -ic'
alias yta='yt --extract-audio --audio-format mp3 --audio-quality 0'
alias ytv='yt-dlp -f "bv*+ba[ext=m4a]/b[ext=mp4]" --merge-output-format mp4'
alias pubip='dig +short myip.opendns.com @resolver1.opendns.com'
alias localip="ip address | grep -Eo 'inet (addr:)?([0-9]*\\.){3}[0-9]*' | grep -Eo '([0-9]*\\.){3}[0-9]*' | grep -v '127.0.0.1'"
alias v='nvim'
alias docker='sudo docker' # always run docker in sudo, cba with docker permissions
alias img='loupe'
alias pdf='evince'
# personal shortcuts for often used dirs
# cd <name> works from anywhere for clients and own projects
CDPATH=.:$HOME/dev/clients:$HOME/dev/own:$HOME/dev
branchall() {
    for i in */; do
        (cd "$i" && echo -n "${i}: " && git rev-parse --abbrev-ref HEAD)
    done
}

md2html() {
    pandoc -s --highlight-style=tango -V colorlinks=true -V linkcolor=blue -V urlcolor=blue -V toccolor=gray -o "${1%.md}.html" "$1"
}
# view markdown file in terminal via lynx and pandoc
md() {
    pandoc "$1" | lynx -stdin
}
# delete all compiled python files
pyclean() {
    find . -type f -name '*.py[co]' -delete -o -type d -name __pycache__ -delete
}

# run fzf script
alias ff='~/.local/bin/ff.sh'
# run fzf for all non hidden dirs
fd() {
    local dir
    dir=$(find "${1:-.}" -type d -not -path '*/[@.]*' 2>/dev/null | fzf +m) && cd "$dir" || exit
}

# completion aliases
if [ -f "$HOME"/.local/bin/complete_alias ] && ! shopt -oq posix; then
    . "$HOME"/.local/bin/complete_alias

    complete -F _complete_alias gps
    complete -F _complete_alias gpl
    complete -F _complete_alias gc
    complete -F _complete_alias ga
    complete -F _complete_alias gd
    complete -F _complete_alias gds
    complete -F _complete_alias gl
    complete -F _complete_alias dotfiles
fi

# gs is a function, so it borrows git's own status completion
if [ -f /usr/share/bash-completion/completions/git ] && ! shopt -oq posix; then
    . /usr/share/bash-completion/completions/git
    __git_complete gs _git_status
fi

# exports
export BROWSER=/usr/bin/brave-browser
export TERMINAL="/usr/bin/alacritty"
export EDITOR=/usr/bin/nvim
export ZK_NOTEBOOK_DIR=~/Documents/notes/
export QT_QPA_PLATFORMTHEME=gtk2
export _JAVA_AWT_WM_NONREPARENTING=1
export PATH=~/.local/bin:$PATH
export PATH=~/node_modules/.bin:$PATH
export PATH=~/.cargo/bin:$PATH
export PATH=$PATH:/usr/local/go/bin
export FZF_DEFAULT_COMMAND='rg --files' # use ripgrep with fzf
export FZF_DEFAULT_OPTS="--layout=reverse --height=60% --preview-window=down:99%:wrap"
export SESSION_MANAGER=
# private settings and tokens, not in the dotfiles repo
[ -f ~/.bashrc.local ] && . ~/.bashrc.local


# pnpm
export PNPM_HOME="/home/m/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

source "$(git rev-parse --show-toplevel 2>/dev/null)/make_completion.bash" 2>/dev/null || true
