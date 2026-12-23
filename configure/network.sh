#!/bin/sh
set -e

sudo mkdir -p /etc/NetworkManager/conf.d

printf '[device]\nwifi.backend=iwd\n' | sudo tee /etc/NetworkManager/conf.d/wifi_backend.conf >/dev/null

sudo systemctl enable --now NetworkManager.service
