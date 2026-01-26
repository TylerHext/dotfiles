# Dotfiles

Personal configuration for i3, nvim, and tmux.

## Setup

```bash
git clone https://github.com/yourusername/dotfiles.git ~/repos/dotfiles
cd ~/repos/dotfiles
./setup.sh
```

The script symlinks configs to:
- `nvim/` → `~/.config/nvim`
- `i3/` → `~/.config/i3`
- `tmux/tmux.conf` → `~/.tmux.conf`

Existing configs are backed up with `.backup` extension.

## Manual Setup

```bash
ln -s ~/repos/dotfiles/nvim ~/.config/nvim
ln -s ~/repos/dotfiles/i3 ~/.config/i3
ln -s ~/repos/dotfiles/tmux/tmux.conf ~/.tmux.conf
```

## Contents

- **i3**: Window manager config
- **nvim**: Neovim config with lazy.nvim
- **tmux**: Terminal multiplexer config
