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
fi
