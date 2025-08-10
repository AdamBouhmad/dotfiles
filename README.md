# Dotfiles

Personal development environment configuration for macOS.

## Features

- **ZSH** configuration with Oh My Zsh
- **Starship** prompt with clean, minimal design
- **Git** configuration with useful aliases
- **Development tools** integration (Rust, Python, Node.js, Docker)
- **Security tools** aliases and functions
- Modern CLI tool replacements (`exa`, `bat`, `ripgrep`, `fzf`)

## Quick Install

```bash
git clone https://github.com/yourusername/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

## What's Included

### Shell Configuration
- `.zshrc` - ZSH configuration with plugins and aliases
- `starship.toml` - Clean terminal prompt configuration

### Git Configuration
- `.gitconfig` - Git user settings and aliases
- `.gitignore_global` - Global gitignore patterns

### Editor Configuration
- `.nanorc` - Nano editor settings

## Manual Setup

If you prefer to install manually:

1. **Install Homebrew** (if not already installed)
2. **Install Oh My Zsh**
3. **Install required plugins**:
   ```bash
   git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
   git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
   ```
4. **Install CLI tools**:
   ```bash
   brew install starship fzf ripgrep bat exa zoxide htop
   ```
5. **Link dotfiles**:
   ```bash
   ln -sf ~/.dotfiles/.zshrc ~/.zshrc
   ln -sf ~/.dotfiles/.gitconfig ~/.gitconfig
   ln -sf ~/.dotfiles/.gitignore_global ~/.gitignore_global
   ln -sf ~/.dotfiles/.nanorc ~/.nanorc
   mkdir -p ~/.config
   ln -sf ~/.dotfiles/starship.toml ~/.config/starship.toml
   ```

## Customization

### Local Configuration
Add personal customizations to `~/.zshrc.local` - this file is sourced automatically and won't be overwritten.

### Git Configuration
Update the git user information in `.gitconfig`:
```
[user]
	name = Your Name
	email = your-email@example.com
```

## Key Features

### Aliases
- `ll` - Enhanced file listing with git status
- `gs` - Git status
- `gc` - Git commit
- `serve` - Quick HTTP server
- `weather` - Terminal weather

### Functions
- `mkproject <name> [type]` - Create and initialize new projects
- Modern CLI tools automatically replace standard commands when available

## Requirements

- macOS
- Zsh shell
- Git