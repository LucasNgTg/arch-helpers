#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed base base-devel cryptsetup efibootmgr neovim networkmanager lvm2 iwd git linux linux-firmware linux-headers reflector snapper sof-firmware rsync grub npm btrfs-progs grub-btrfs snap-pac zram-generator zsh
