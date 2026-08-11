#!/usr/bin/env bash
# Ubuntu 24.04 / GNOME 46 desktop setup — Razer Blade
# Rebuilds the environment configured 2026-08-09. Idempotent.

set -euo pipefail
SRC="$HOME/src"; mkdir -p "$SRC"

echo "==> APT packages"
sudo apt update
sudo apt install -y zsh git curl wget unzip build-essential jq \
  eza bat fd-find ripgrep fzf gnome-tweaks gnome-shell-extension-manager \
  gnome-themes-extra sassc dconf-cli uuid-runtime fonts-inter

echo "==> Nerd Font"
if ! fc-list | grep -qi "JetBrainsMono Nerd Font"; then
  mkdir -p "$HOME/.local/share/fonts"
  wget -qO /tmp/JBM.zip https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/JetBrainsMono.zip
  unzip -qo /tmp/JBM.zip -d "$HOME/.local/share/fonts/JetBrainsMono"
  fc-cache -f
fi

echo "==> Starship"
command -v starship >/dev/null || curl -sS https://starship.rs/install.sh | sh -s -- -y

echo "==> Themes"
cp_repo() { [ -d "$2" ] && git -C "$2" pull -q || git clone --depth=1 -q "$1" "$2"; }
cp_repo https://github.com/vinceliuice/Orchis-theme "$SRC/Orchis-theme"
cp_repo https://github.com/vinceliuice/Tela-circle-icon-theme "$SRC/Tela-circle-icon-theme"
cp_repo https://github.com/vinceliuice/McMojave-cursors "$SRC/McMojave-cursors"
cp_repo https://github.com/Gogh-Co/Gogh "$SRC/Gogh"
(cd "$SRC/Orchis-theme" && ./install.sh -c dark -t default -s compact --tweaks macos)
(cd "$SRC/Tela-circle-icon-theme" && ./install.sh -a)
(cd "$SRC/McMojave-cursors" && ./install.sh)
(cd "$SRC/Gogh/installs" && TERMINAL=gnome-terminal ./snazzy.sh) || echo "    Snazzy exists"

gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com || true

echo "==> Fonts"
gsettings set org.gnome.desktop.interface font-name 'Inter 11'
gsettings set org.gnome.desktop.interface document-font-name 'Inter 11'
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font Mono 12'
gsettings set org.gnome.desktop.wm.preferences titlebar-font 'Inter Semi-Bold 11'
gsettings set org.gnome.desktop.interface font-hinting 'slight'
gsettings set org.gnome.desktop.interface font-antialiasing 'rgba'

echo "==> Appearance"
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'Orchis-Dark-Compact'
gsettings set org.gnome.desktop.interface icon-theme 'Tela-circle-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'McMojave-cursors'
gsettings set org.gnome.shell.extensions.user-theme name 'Orchis-Dark-Compact'

echo "==> Dock"
D=org.gnome.shell.extensions.dash-to-dock
gsettings set $D dock-position 'BOTTOM'
gsettings set $D extend-height false
gsettings set $D dash-max-icon-size 44
gsettings set $D show-trash false
gsettings set $D show-mounts false
gsettings set $D click-action 'minimize-or-previous'

echo "==> Tiling"
T=org.gnome.shell.extensions.tiling-assistant
gsettings set $T enable-tiling-popup true
gsettings set $T dynamic-keybinding-behavior 2
gsettings set $T window-gap 8

echo "==> Dotfiles"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ln -sf "$DIR/.zshrc" "$HOME/.zshrc"
mkdir -p "$HOME/.config"
ln -sf "$DIR/starship.toml" "$HOME/.config/starship.toml"
[ "$SHELL" = "$(command -v zsh)" ] || chsh -s "$(command -v zsh)"

echo
echo "Done. Manual steps: log out/in; set Snazzy default + JetBrainsMono Nerd Font"
echo "Mono 12 in Terminal prefs; install Blur My Shell + Just Perfection; set wallpaper."
