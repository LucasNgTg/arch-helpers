#!/bin/sh

sudo touch /etc/NetworkManager/conf.d/wifi_backend.conf

sudo echo "[device]\nwifi.backend=iwd" >> /etc/NetworkManager/conf.d/wifi_backend.conf

sudo systemctl enable --now NetworkManager.service
