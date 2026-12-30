#!/bin/sh
set -e

DIR=$(cd "$(dirname "$0")" && pwd)

sh "$DIR/configure/pacman.sh"
sh "$DIR/configure/time-locale.sh"
sh "$DIR/configure/host.sh"
sh "$DIR/configure/zram.sh"

sh "$DIR/install/master-install.sh"

sh "$DIR/configure/network.sh"
sh "$DIR/configure/nouveau.sh"
sh "$DIR/configure/keyd.sh"

sudo systemctl enable --now sshd
sudo systemctl enable --now bluetooth
sudo systemctl enable --now reflector.timer
sudo systemctl enable --now libvirtd
sudo systemctl enable --now firewalld

sh "$DIR/configure/pipewire.sh"
