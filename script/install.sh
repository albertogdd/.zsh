#!/usr/bin/env bash
# Set up this zsh configuration on a fresh Debian/Ubuntu machine.
# Run as your normal user (not with sudo): it asks for sudo only for apt.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ $EUID -eq 0 ]]; then
  echo "Run 'make install' as your normal user, not with sudo." >&2
  exit 1
fi

if [[ "$REPO_DIR" != "$HOME/.zsh" ]]; then
  echo "This repo must be cloned to ~/.zsh (found at $REPO_DIR)." >&2
  exit 1
fi

echo "==> Installing packages"
sudo apt-get update
sudo apt-get install -y zsh git curl bat neofetch fontconfig

echo "==> Fetching plugins and theme (git submodules)"
git -C "$REPO_DIR" submodule update --init --recursive

echo "==> Installing fzf binary"
"$REPO_DIR/plugin/fzf/install" --bin

echo "==> Installing MesloLGS Nerd Font (needed by powerlevel10k)"
FONT_DIR="$HOME/.local/share/fonts"
FONT_URL="https://github.com/romkatv/powerlevel10k-media/raw/master"
mkdir -p "$FONT_DIR"
for style in "Regular" "Bold" "Italic" "Bold Italic"; do
  file="MesloLGS NF ${style}.ttf"
  [[ -f "$FONT_DIR/$file" ]] || curl -fsSL -o "$FONT_DIR/$file" "$FONT_URL/${file// /%20}"
done
fc-cache -f "$FONT_DIR" >/dev/null

echo "==> Pointing zsh at ~/.zsh"
if ! grep -qs '^ZDOTDIR=' "$HOME/.zshenv"; then
  echo 'ZDOTDIR="$HOME/.zsh"' >> "$HOME/.zshenv"
fi

if [[ ! -f "$REPO_DIR/.tokens" ]]; then
  echo "==> Creating .tokens from .tokens.example (fill in your values)"
  cp "$REPO_DIR/.tokens.example" "$REPO_DIR/.tokens"
  chmod 600 "$REPO_DIR/.tokens"
fi

ZSH_PATH="$(command -v zsh)"
if [[ "${SHELL:-}" != "$ZSH_PATH" ]]; then
  echo "==> Setting zsh as the default shell"
  chsh -s "$ZSH_PATH"
fi

echo
echo "Done. Set your terminal font to 'MesloLGS NF' and open a new terminal."
