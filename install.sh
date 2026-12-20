#!/usr/bin/env bash
# Instala dotfiles via symlink (Linux, WSL, macOS). Idempotente; faz backup do que existir.
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"
BK="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
OS="$(uname -s)"

link() { # origem destino
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then return; fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then mkdir -p "$BK"; mv "$dst" "$BK/"; echo "backup: $dst"; fi
  ln -s "$src" "$dst"; echo "link: $dst"
}

# pacotes (pule com SKIP_PACKAGES=1)
if [ -n "${SKIP_PACKAGES:-}" ]; then echo "pacotes: pulado"
elif [ "$OS" = Darwin ]; then
  command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  brew install git gnupg pinentry-mac neovim tmux zsh lazygit lazydocker gh fzf ripgrep
  gem install tmuxinator 2>/dev/null || brew install tmuxinator
elif command -v apt >/dev/null; then
  sudo apt update && sudo apt install -y git gnupg neovim tmux zsh fzf ripgrep gh tmuxinator
elif command -v dnf >/dev/null; then
  sudo dnf install -y git gnupg2 neovim tmux zsh fzf ripgrep gh tmuxinator
fi

# fonte: Meslo Nerd Font (terminal/VS Code: "MesloLGS Nerd Font")
if [ "$OS" = Darwin ]; then
  command -v brew >/dev/null && brew install --cask font-meslo-lg-nerd-font || true
elif ! fc-list 2>/dev/null | grep -qi "MesloLGS Nerd Font"; then
  FD="$HOME/.local/share/fonts/MesloNerdFont"; mkdir -p "$FD"
  if curl -fsSL -o /tmp/Meslo.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.zip && unzip -qo /tmp/Meslo.zip -d "$FD"; then
    fc-cache -f && echo "fonte Meslo instalada (reinicie o VS Code)"
  else echo "aviso: falha ao baixar a fonte Meslo"; fi
fi

# home
for f in .tmux.conf .gitconfig .zshrc .bashrc; do link "$DOT/home/$f" "$HOME/$f"; done
[ "$OS" = Darwin ] && [ -f "$DOT/home/.zshrc.mac" ] && link "$DOT/home/.zshrc.mac" "$HOME/.zshrc"

# ~/.config
for d in tmuxinator lazygit lazydocker alacritty kitty zellij; do link "$DOT/config/$d" "$HOME/.config/$d"; done
# lazygit/lazydocker no macOS usam ~/Library/Application Support
if [ "$OS" = Darwin ]; then
  link "$DOT/config/lazygit" "$HOME/Library/Application Support/lazygit"
  link "$DOT/config/lazydocker" "$HOME/Library/Application Support/jesseduffield/lazydocker"
fi

# neovim (repo próprio)
"$DOT/scripts/nvim-distros.sh"

# spaceship: mostrar versão do Docker também com compose.yml / Dockerfile.*
"$DOT/scripts/patch-spaceship.sh" || true

# gpg: pinentry no macOS + chave pública
if [ "$OS" = Darwin ]; then
  mkdir -p ~/.gnupg && chmod 700 ~/.gnupg
  echo "pinentry-program $(brew --prefix)/bin/pinentry-mac" > ~/.gnupg/gpg-agent.conf
fi
gpg --import "$DOT/gpg/public-key.asc" 2>/dev/null || true

echo; echo "Pronto. Para as chaves privadas: scripts/restore-secrets.sh <secrets-*.tar.gpg>"
