#!/bin/sh
set -e

CONFIG_FILE="/etc/systemd/zram-generator.conf"

sudo mkdir -p /etc/systemd
printf '[zram0]\nzram-size = ram / 2\ncompression-algorithm = zstd\n' | sudo tee "$CONFIG_FILE" > /dev/null

SYSCTL_FILE="/etc/sysctl.d/99-vm-zram-parameters.conf"

printf 'vm.swappiness = 180\nvm.watermark_boost_factor = 0\nvm.watermark_scale_factor = 125\nvm.page-cluster = 0\n' | sudo tee "$SYSCTL_FILE" > /dev/null
sudo sysctl --system

sudo systemctl daemon-reload
sudo systemctl start systemd-zram-setup@zram0.service
