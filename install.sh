#!/bin/bash
set -e

echo "=== [1/4] Syncing Homebrew Packages ==="
brew bundle --file="$HOME/.dotfiles/Brewfile"

echo "=== [2/4] Linking Aerospace Configs ==="
mkdir -p "$HOME/.config/aerospace" "$HOME/.config/ghostty"
ln -sf "$HOME/.dotfiles/aerospace/aerospace.toml" "$HOME/.config/aerospace/aerospace.toml"
rm -rf "$HOME/.config/sketchybar"
ln -sfn "$HOME/.dotfiles/sketchybar" "$HOME/.config/sketchybar"
ln -sf "$HOME/.dotfiles/ghostty/config" "$HOME/.config/ghostty/config"
ln -sf "$HOME/.dotfiles/starship/starship.toml" "$HOME/.config/starship.toml"

# Add Aerospace HUD shell integrations to .zshrc once
if ! grep -q "starship init zsh" "$HOME/.zshrc" 2>/dev/null; then
  cat << 'ZSH' >> "$HOME/.zshrc"

# --- Aerospace HUD Shell Config ---
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
alias ls="eza --icons --git"
alias cat="bat"
alias sysmon="btop"
ZSH
fi

echo "=== [3/4] Applying Zero-Latency macOS Tweaks ==="
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.15
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
killall Dock Finder || true

echo "=== [4/4] Launching Avionics Services ==="
brew services restart sketchybar
open -a AeroSpace
open -a Stats

echo "=== Setup Complete: All Systems Nominal ==="
