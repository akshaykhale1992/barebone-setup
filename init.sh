#!/usr/bin/env bash
#
# init.sh - install and set up Zsh (Oh My Zsh + Starship), Tmux (TPM + plugins),
# and Neovim (LazyVim) from this repo's barebone configs.
#
# Usage: ./init.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"

log()  { printf '\033[1;32m==>\033[0m %s\n' "$1"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$1"; }

backup_and_link() {
  # backup_and_link <source> <target>
  local src="$1" dst="$2"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    warn "Backing up existing $dst -> ${dst}.bak.${TIMESTAMP}"
    mv "$dst" "${dst}.bak.${TIMESTAMP}"
  fi
  mkdir -p "$(dirname "$dst")"
  cp -R "$src" "$dst"
}

detect_pkg_manager() {
  if command -v brew >/dev/null 2>&1; then
    echo "brew"
  elif command -v apt-get >/dev/null 2>&1; then
    echo "apt"
  else
    echo "none"
  fi
}

install_packages() {
  local pkg_manager
  pkg_manager="$(detect_pkg_manager)"

  case "$pkg_manager" in
    brew)
      log "Installing zsh, tmux, neovim, git, curl via Homebrew..."
      brew install zsh tmux neovim git curl
      ;;
    apt)
      log "Installing zsh, tmux, neovim, git, curl via apt-get..."
      sudo apt-get update -y
      sudo apt-get install -y zsh tmux neovim git curl
      ;;
    *)
      warn "No supported package manager (brew/apt-get) found. Install zsh, tmux, neovim, git, and curl manually, then re-run this script."
      exit 1
      ;;
  esac
}

install_oh_my_zsh() {
  if [ -d "$HOME/.oh-my-zsh" ]; then
    log "Oh My Zsh already installed, skipping."
  else
    log "Installing Oh My Zsh..."
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  fi
}

install_starship() {
  if command -v starship >/dev/null 2>&1; then
    log "Starship already installed, skipping."
  else
    log "Installing Starship prompt (required by .zshrc)..."
    local pkg_manager
    pkg_manager="$(detect_pkg_manager)"
    if [ "$pkg_manager" = "brew" ]; then
      brew install starship
    else
      curl -sS https://starship.rs/install.sh | sh -s -- -y
    fi
  fi
}

setup_zsh() {
  log "Setting up Zsh..."
  install_oh_my_zsh
  install_starship
  backup_and_link "$REPO_DIR/zsh/.zshrc" "$HOME/.zshrc"
  log "Zsh setup done."
}

setup_tmux() {
  log "Setting up Tmux..."
  backup_and_link "$REPO_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
  backup_and_link "$REPO_DIR/tmux/.tmux" "$HOME/.tmux"
  log "Tmux setup done (plugins vendored in ~/.tmux/plugins, no TPM install step needed)."
}

setup_neovim() {
  log "Setting up Neovim..."
  backup_and_link "$REPO_DIR/neovim/nvim" "$HOME/.config/nvim"
  log "Neovim setup done. lazy.nvim will bootstrap plugins on first launch."
}

main() {
  install_packages
  setup_zsh
  setup_tmux
  setup_neovim

  log "Installing Rust..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  echo
  log "Installing Bun..."
  curl -fsSL https://bun.sh/install | sh
  echo

  log "All done."
  echo
  echo "Next steps:"
  echo "  - Restart your shell or run 'exec zsh' to load the new Zsh config."
  echo "  - Launch tmux and press 'prefix + I' if you ever need to reinstall/update plugins."
  echo "  - Launch nvim; LazyVim will install its plugins automatically on first run."
  echo "  - To make zsh your default shell: chsh -s \$(command -v zsh)"
}

main "$@"
