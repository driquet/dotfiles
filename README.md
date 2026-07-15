# My dotfiles

### Install with stow

From the repo root:

```bash
stow ghostty fastfetch zsh nvim
```

This symlinks:

- `ghostty/.config/ghostty/` → `~/.config/ghostty/`
- `fastfetch/.config/fastfetch/` → `~/.config/fastfetch/`
- `nvim/.config/nvim/` → `~/.config/nvim/`
- `zsh/.config/zsh/` → `~/.config/zsh/`
- `zsh/.zshrc` → `~/.zshrc`

Optional: copy machine-specific overrides:

```bash
cp zsh/.config/zsh/local.zsh.example ~/.config/zsh/local.zsh
```

### Neovim dependencies (Homebrew)

```bash
brew install neovim ripgrep fd
```

### Zsh dependencies (Homebrew)

```bash
brew install go fastfetch zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search
```

The prompt uses the [Agnoster](https://github.com/agnoster/agnoster-zsh-theme) theme (vendored in `zsh/.config/zsh/themes/`). It needs a Powerline or Nerd Font — Ghostty is already set to JetBrains Mono Nerd Font. Set `DEFAULT_USER` in `00-env.zsh` to your local username so the prompt hides `user@host` on your own machine.
