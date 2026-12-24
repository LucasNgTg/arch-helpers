#!/bin/sh
set -e

sh ./configure/pacman.sh
sh ./install/base.sh
sh ./install/intel.sh
sh ./configure/network.sh
sh ./configure/btrfs-snapper.sh
sh ./configure/nouveau.sh
sh ./configure/zram.sh
sh ./configure/keyd.sh
sh ./configure/pipewire.sh
sh ./configure/ly.sh
sh ./install/yay.sh

sh ./install/nvidia.sh
sh ./install/desktop.sh
sh ./install/terminal.sh
sh ./install/python.sh
sh ./install/utils.sh
sh ./install/dev.sh
sh ./install/apps.sh
sh ./install/fonts.sh
sh ./install/wiki.sh
sh ./install/scholar.sh
