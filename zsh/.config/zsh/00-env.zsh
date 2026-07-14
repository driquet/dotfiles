export EDITOR=nvim
export DEFAULT_USER=driquet

if command -v brew &>/dev/null; then
  eval "$(brew shellenv)"
fi

path=(
  $HOME/bin
  $HOME/.local/bin
  $path
)

if command -v go &>/dev/null; then
  export GOPATH="${GOPATH:-$(go env GOPATH)}"
  path=($GOPATH/bin $path)
fi

# zoxide — smarter cd
if command -v zoxide &>/dev/null; then
  eval "$(zoxide init zsh --cmd cd)"
fi
