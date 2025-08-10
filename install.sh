#!/bin/bash

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check macOS
check_os() {
    if [[ "$OSTYPE" != "darwin"* ]]; then
        error "This script is for macOS only"
        exit 1
    fi
}

# Install Homebrew
install_homebrew() {
    if ! command -v brew &> /dev/null; then
        info "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        
        if [[ -f "/opt/homebrew/bin/brew" ]]; then
            echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
            eval "$(/opt/homebrew/bin/brew shellenv)"
        fi
        success "Homebrew installed"
    fi
}

# Install tools
install_tools() {
    info "Installing CLI tools..."
    brew install starship fzf ripgrep bat exa zoxide htop git
    success "Tools installed"
}

# Install Oh My Zsh
install_oh_my_zsh() {
    if [ ! -d "$HOME/.oh-my-zsh" ]; then
        info "Installing Oh My Zsh..."
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
        success "Oh My Zsh installed"
    fi
}

# Install ZSH plugins
install_plugins() {
    info "Installing ZSH plugins..."
    
    if [ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions" ]; then
        git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
    fi
    
    if [ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting" ]; then
        git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
    fi
    
    success "Plugins installed"
}

# Backup existing files
backup_files() {
    backup_dir="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$backup_dir"
    
    for file in .zshrc .gitconfig .gitignore_global .nanorc; do
        [ -f "$HOME/$file" ] && cp "$HOME/$file" "$backup_dir/"
    done
    
    [ -f "$HOME/.config/starship.toml" ] && cp "$HOME/.config/starship.toml" "$backup_dir/"
    
    info "Backup created at $backup_dir"
}

# Install dotfiles
install_dotfiles() {
    info "Installing dotfiles..."
    
    DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    
    # Link dotfiles
    ln -sf "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
    ln -sf "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
    ln -sf "$DOTFILES_DIR/.gitignore_global" "$HOME/.gitignore_global"
    ln -sf "$DOTFILES_DIR/.nanorc" "$HOME/.nanorc"
    
    # Starship config
    mkdir -p "$HOME/.config"
    ln -sf "$DOTFILES_DIR/starship.toml" "$HOME/.config/starship.toml"
    
    # FZF setup
    command -v fzf &> /dev/null && $(brew --prefix)/opt/fzf/install --all --no-bash --no-fish
    
    success "Dotfiles installed"
}

# Create directories
create_dirs() {
    info "Creating directories..."
    mkdir -p "$HOME/Projects"/{Rust,Python,JavaScript}
    success "Directories created"
}

main() {
    echo "🚀 Dotfiles Installation"
    echo "========================"
    echo
    
    check_os
    install_homebrew
    install_tools
    install_oh_my_zsh
    install_plugins
    backup_files
    install_dotfiles
    create_dirs
    
    echo
    success "Installation complete!"
    info "Restart your terminal or run: source ~/.zshrc"
    info "Set ZSH as default shell: chsh -s \$(which zsh)"
    info "Update git config with your name/email in .gitconfig"
}

main "$@"