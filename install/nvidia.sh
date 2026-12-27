#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed nvidia-prime nvidia-settings mesa lib32-mesa

yay -S --noconfirm --needed lib32-nvidia-580xx-utils nvidia-580xx-utils
