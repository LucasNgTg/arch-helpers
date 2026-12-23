#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed bind bluez-utils btop fastfetch fd firewalld gamemode gvfs gvfs-mtp keyd lazygit nftables ntp print-manager pacman-contrib stow tlp unzip usb_modeswitch wget yazi zip 7zip cloudflared docker docker-compose flameshot xdg-terminal-exec syncthing

yay -S --noconfirm --needed dragon-drop figma-agent-linux-bin fuse-archive paccache-hook snap-pac-grub wleave xdg-desktop-portal-termfilechooser-hunkyburrito-git zram-swap-git
