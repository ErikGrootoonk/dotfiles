# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
*i*) ;;
*) return ;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
  debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
xterm-color | *-256color) color_prompt=yes ;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
  if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
    # We have color support; assume it's compliant with Ecma-48
    # (ISO/IEC-6429). (Lack of such support is extremely rare, and such
    # a case would tend to support setf rather than setaf.)
    color_prompt=yes
  else
    color_prompt=
  fi
fi

if [ "$color_prompt" = yes ]; then
  PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
  PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm* | rxvt*)
  PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
  ;;
*) ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
  alias ls='ls --color=auto'
  alias dir='dir --color=auto'
  alias vdir='vdir --color=auto'

  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -l'
alias la='ls -A'
alias l='ls -CF'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
  . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

alias ga='git add -A'
alias gcom='git commit -m'
alias gst='git status'
alias pull='git pull'
alias push='git push'
alias t='tree -L 1'
alias weeknr='date +%V'
alias k='kubectl'
alias kgc='k config get-contexts'
alias kuc='k config use-context'
alias stepserver='az ssh vm --ip maz000-vm-p0003.prhs.azure'
alias update='sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y'
alias v='NVIM_APPNAME=smallnvim nvim'
alias vide='NVIM_APPNAME=neo-ide nvim'
alias astro='NVIM_APPNAME=astronvim nvim'
alias vf='nvim $(fzf --preview="batcat --color=always {}")'
alias fz='fzf --preview="batcat --color=always {}"'
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export EDITOR="code --wait"
export VISUAL="code --wait"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# vdi 
alias wvdi='mstsc.exe /w:2500 /h:1350 &'
alias tvdi='mstsc.exe /w:3390 /h:1350 &'


# argocd-agentctl
alias argocd-agentctl='argocd-agentctl-linux-amd64'

# set az subscription
alias azhosting='az account set --subscription 7ec1b79e-457c-4560-92e2-b458e6220dea'
alias azbeedr='az account set --subscription b46e95f5-a028-4509-bf55-e379bf368803'
alias azsoftware='az account set --subscription dff45e18-79ba-4bdf-8d25-ce5b24a48482'



# git status

source /etc/bash_completion.d/git-prompt
export GIT_PS1_SHOWDIRTYSTATE=1
export PS1='\[\e]0;\u@\h: \w\a\]${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]$(__git_ps1 "(%s)")\$ '

export PATH="$HOME/.local/bin:$PATH"


# set GTK theme
export GTK_THEME=Adwaita:dark

# export kubeconfig
#export KUBECONFIG=$(find /home/erik/.kube/ -name "*.yaml" -type f | tr '\n' ':' | sed 's/:$//')

# Set up fzf key bindings fuzzy completion
eval "$(fzf --bash)"

eval "$(zoxide init bash)"

zoek() {
  : | fzf --ansi --disabled --query "${1:-}" \
      --bind "start:reload:rg --column --line-number --no-heading --color=always {q} -g '*.md'" \
      --bind "change:reload:rg --column --line-number --no-heading --color=always {q} -g '*.md' || true" \
      --delimiter : \
      --preview 'rg --pretty --context 3 {q} {1}' \
      --bind 'enter:become(nvim +{2} {1})'
}

dagen() {
  echo $(( ($(date +%s) - $(date -d "$1" +%s)) / 86400 ))
}

zones() {
    kubectl get nodes -L topology.kubernetes.io/zone
}

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)"
