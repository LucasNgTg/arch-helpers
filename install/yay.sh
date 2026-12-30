#!/bin/sh
set -e

sudo pacman -S --needed --noconfirm base-devel git

if ! command -v yay >/dev/null 2>&1; then
  rm -rf /tmp/yay-bin
  (
    cd /tmp
    git clone https://aur.archlinux.org/yay-bin.git
    cd yay-bin
    makepkg -si --noconfirm
  )
  rm -rf /tmp/yay-bin

  if [ -n "$HOME" ]; then
    YAY_CONF_DIR="$HOME/.config/yay"
  else
    printf "[yay installation] Username: "
    read -r NAME
    YAY_CONF_DIR="/home/$NAME/.config/yay"
  fi

  mkdir -p "$YAY_CONF_DIR"
  printf '{\n  "removemake": "yes"\n}\n' > "$YAY_CONF_DIR/config.json"
fi
