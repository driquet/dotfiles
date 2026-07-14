# Bootstrap: load modular zsh config from ~/.config/zsh/
ZSH_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

for config_file in "$ZSH_CONFIG_DIR"/*.zsh(N); do
  [[ $(basename "$config_file") == local.zsh ]] && continue
  source "$config_file"
done
