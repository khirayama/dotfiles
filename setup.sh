#!/bin/sh

set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if [ ! -x /opt/homebrew/bin/brew ]; then
  echo "Homebrew is not installed. See https://brew.sh/" >&2
  exit 1
fi
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# Dotfiles
mkdir -p "$HOME/.config/herdr" "$HOME/.config/ghostty"
ln -sf "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES_DIR/vimrc" "$HOME/.vimrc"
ln -sf "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"
ln -sf "$DOTFILES_DIR/herdr/config.toml" "$HOME/.config/herdr/config.toml"
ln -sf "$DOTFILES_DIR/ghostty/config" "$HOME/.config/ghostty/config"
echo "Dotfiles linked from $DOTFILES_DIR"

# Node (the Brewfile's npm packages and vim-prettier need it). Keeps an existing default.
brew list fnm >/dev/null 2>&1 || brew install fnm
eval "$(fnm env --shell bash)"
fnm default >/dev/null 2>&1 || fnm install --lts
fnm use default

# Packages. brew bundle runs npm without fnm's node on PATH, so the Brewfile's npm entries go through npm itself.
grep -v '^npm ' "$DOTFILES_DIR/Brewfile" | brew bundle install --no-upgrade --file=-
NPM_PACKAGES=$(sed -n 's/^npm "\([^"]*\)".*/\1/p' "$DOTFILES_DIR/Brewfile")
if [ -n "$NPM_PACKAGES" ]; then
  # shellcheck disable=SC2086
  npm install -g $NPM_PACKAGES
fi

# Vim plugins. Headless vim-plug exits non-zero even on success, so the status is ignored.
curl -fLo "$HOME/.vim/autoload/plug.vim" --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
vim -Es -u "$HOME/.vimrc" -i NONE +PlugInstall +qall || true
echo "Vim plugins installed in $HOME/.vim/plugged (run :PlugInstall in Vim if any are missing)"
