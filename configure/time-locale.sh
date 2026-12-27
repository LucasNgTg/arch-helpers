#!/bin/sh
set -e

ln -sf /usr/share/zoneinfo/America/Sao_Paulo /etc/localtime
hwclock --systohc

sed -i '158s/.//' /etc/locale.gen # English (Ireland)
locale-gen

echo "LANG=en_IE.UTF-8" >> /etc/locale.conf
echo "KEYMAP=us" >> /etc/vconsole.conf
