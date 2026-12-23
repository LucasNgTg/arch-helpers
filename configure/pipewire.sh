#!/bin/sh
set -e

# Install needed multimedia components
sudo pacman -S --noconfirm --needed pipewire pipewire-pulse pipewire-alsa pipewire-jack wireplumber

# Enable user services (note: these run as the user, not root)
# We can't enable user services with sudo, so we instruct the user to run this
# Or we can enable them for all users via systemctl --global (if preferred)
# or via the user script.
#
# Since this script runs as root (master-install.sh), we can't enable user services directly.
# The user needs to run: systemctl --user enable --now pipewire.service wireplumber.service
echo "To finish pipewire setup, run as your user:"
echo "systemctl --user enable --now pipewire.service pipewire-pulse.service wireplumber.service"
