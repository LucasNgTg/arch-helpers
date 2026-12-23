#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed nvidia-prime nvidia-settings

yay -S --noconfirm --needed lib32-nvidia-580xx-utils nvidia-580xx-utils
