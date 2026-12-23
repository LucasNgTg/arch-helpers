#!/bin/sh
set -e

# 1. Ensure keyd config directory exists
sudo mkdir -p /etc/keyd

# 2. Provide a sample configuration (Caps Lock -> Control/Escape)
# This is the most common use case for keyd.
if [ ! -f /etc/keyd/default.conf ]; then
    printf "[ids]\n*\n\n[main]\n# Maps capslock to escape when pressed and control when held.\n[ids]\n*\n[main]\ncapslock = esc\ncapslock+esc = capslock\n" | sudo tee /etc/keyd/default.conf > /dev/null
fi

# 3. Enable and start keyd
sudo systemctl enable --now keyd.service
