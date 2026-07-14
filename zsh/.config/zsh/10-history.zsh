# When you type 'a' then up or down, it looks for commands starting with 'a'
SAVEHIST=20000
HISTSIZE=20000
HISTFILE=~/.zsh_history
setopt inc_append_history

if [[ -f "$(brew --prefix)/share/zsh-history-substring-search/zsh-history-substring-search.zsh" ]]; then
  source "$(brew --prefix)/share/zsh-history-substring-search/zsh-history-substring-search.zsh"
fi

bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down
