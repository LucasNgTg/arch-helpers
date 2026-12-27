#!/bin/sh
set -e

sh ./configure/time-locale.sh
sh ./configure/host.sh

sh ./install/master-install.sh

sh ./configure/network.sh
sh ./configure/nouveau.sh
sh ./configure/keyd.sh

systemctl enable --now sshd
systemctl enable --now bluetooth
systemctl enable --now reflector.timer
systemctl enable --now libvirtd
systemctl enable --now firewalld
