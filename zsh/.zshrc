# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

eval "$(zoxide init zsh)"

alias ws="python3 -m http.server"
alias ga="git add -A"
alias gcom="git commit -m"
alias gst="git status"
alias pull="git pull"
alias push="git push"
alias t="tree -L1"
alias weer="curl wttr.in/Warnsveld"
alias lnvim='NVIM_APPNAME=lspnvim nvim'

export PATH="/opt/homebrew/bin:$PATH"

zoek() {
  : | fzf --ansi --disabled --query "${1:-}" \
      --bind "start:reload:rg --column --line-number --no-heading --color=always {q} -g '*.md'" \
      --bind "change:reload:rg --column --line-number --no-heading --color=always {q} -g '*.md' || true" \
      --delimiter : \
      --preview 'rg --pretty --context 3 {q} {1}' \
      --bind 'enter:become(nvim +{2} {1})'
}


dagen() {
  local fmt
  if [[ $1 == <->-<->-<-> && ${1##*-} == ???? ]]; then
    fmt="%d-%m-%Y"
  else
    fmt="%Y-%m-%d"
  fi
  echo $(( ($(date +%s) - $(date -j -f "$fmt %H:%M:%S" "$1 00:00:00" +%s)) / 86400 ))
}
