### Navigation
cx() { cd "$@" && l; }
fcd() { cd "$(fd --type d --strip-cwd-prefix --exclude .git | fzf)" && l; }
fv() { nvim "$(fd --type f --strip-cwd-prefix --exclude .git | fzf)"; }

### LS
alias ls='ls -G'
alias ll='ls -lAh'
alias la='ls -A'

# Eza
alias l="eza -l --icons --git -a"
alias lt="eza --tree --level=2 --long --icons --git"
alias ltree="eza --tree --level=2  --icons --git"

### Latex
alias latexmk='latexmk -pvc'

### Git
alias gs='git status'
alias gc='git commit'
alias gl="git log --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"

### Process
alias psgrep='ps -ef | grep'
alias k9='kill -9'

### Commands
alias o='open'
alias grep='grep --color=auto'
alias vim='nvim -p'

### SSH
alias ssh='TERM=xterm ssh'
