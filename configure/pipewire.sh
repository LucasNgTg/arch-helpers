#!/bin/sh
set -e

echo "To finish pipewire setup, run as your user:"
echo "systemctl --user enable --now pipewire.service pipewire-pulse.service wireplumber.service"
