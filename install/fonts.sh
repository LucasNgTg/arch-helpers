#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed otf-font-awesome ttf-jetbrains-mono-nerd noto-fonts-cjk noto-fonts-extra

yay -S --noconfirm --needed ttf-ms-fonts
