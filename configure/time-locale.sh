#!/bin/sh
set -e

sudo ln -sf /usr/share/zoneinfo/America/Sao_Paulo /etc/localtime
sudo hwclock --systohc

sudo sed -i 's/^#en_IE.UTF-8 UTF-8/en_IE.UTF-8 UTF-8/' /etc/locale.gen
sudo locale-gen

printf 'LANG=en_IE.UTF-8\n' | sudo tee /etc/locale.conf > /dev/null
printf 'KEYMAP=us\n' | sudo tee /etc/vconsole.conf > /dev/null
