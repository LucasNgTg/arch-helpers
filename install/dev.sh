#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed octave opencode texlive

yay -S --noconfirm --needed headroom-ai-bin nodejs-http-server omniroute vscodium-bin
