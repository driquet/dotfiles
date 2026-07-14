# Example usage: mcd toto
mcd() {
  mkdir -p "$1" && cd "$1"
}

# Go back n directories. Example usage: b 3
b() {
  local count=0
  local str=""
  while (( count < $1 )); do
    str="${str}../"
    (( count++ ))
  done
  cd "$str"
}

# fkill — kill process via fzf
fkill() {
  local pid
  pid=$(ps -ef | sed 1d | fzf -m | awk '{print $2}')

  if [[ -n "$pid" ]]; then
    kill -${1:-9} $pid
  fi
}

# fshow — git commit browser
fshow() {
  local out shas sha q k
  while out=$(
    git log --graph --color=always \
      --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" "$@" |
    fzf --ansi --multi --no-sort --reverse --query="$q" \
      --print-query --expect=ctrl-d
  ); do
    q=$(head -1 <<< "$out")
    k=$(head -2 <<< "$out" | tail -1)
    shas=$(sed '1,2d;s/^[^a-z0-9]*//;/^$/d' <<< "$out" | awk '{print $1}')
    [[ -z "$shas" ]] && continue
    if [[ "$k" == ctrl-d ]]; then
      git diff --color=always $shas | less -R
    else
      for sha in $shas; do
        git show --color=always $sha | less -R
      done
    fi
  done
}

autoload -Uz zmv
