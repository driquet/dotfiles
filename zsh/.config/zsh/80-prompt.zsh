# Agnoster — https://github.com/agnoster/agnoster-zsh-theme
# Requires a Powerline-patched or Nerd Font (Ghostty: JetBrains Mono Nerd Font).
# DEFAULT_USER (in 00-env.zsh) hides user@host when logged in locally as that user.

AGNOSTER_THEME="$ZSH_CONFIG_DIR/themes/agnoster.zsh-theme"

if [[ -f "$AGNOSTER_THEME" ]]; then
  # agnoster sets prompt_opts for Oh My Zsh; enable them manually without OMZ
  setopt prompt_subst prompt_cr prompt_percent
  source "$AGNOSTER_THEME"
  prompt_agnoster_precmd
else
  PROMPT='%F{cyan}%n@%m%f %F{blue}%~%f %# '
fi
