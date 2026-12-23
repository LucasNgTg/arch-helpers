#!/bin/sh
set -e

# 1. Configure zram-swap
# We use the _zram_ prefixed variables required by the zram-swap-git script
CONFIG_FILE="/etc/default/zram-swap"

if [ ! -f "$CONFIG_FILE" ]; then
    sudo mkdir -p /etc/default
    # _zram_fraction="1/2" as requested
    echo "_zram_algorithm=\"zstd\"\n_zram_fraction=\"1/2\"" | sudo tee "$CONFIG_FILE" > /dev/null
else
    # Update existing configuration
    sudo sed -i 's/^#\?_zram_algorithm=.*/_zram_algorithm="zstd"/' "$CONFIG_FILE"
    sudo sed -i 's/^#\?_zram_fraction=.*/_zram_fraction="1\/2"/' "$CONFIG_FILE"
fi

# 2. Optimize swappiness and vfs_cache_pressure per Arch Wiki
# Using the filename recommended by the wiki: /etc/sysctl.d/99-vm-zram-parameters.conf
SYSCTL_FILE="/etc/sysctl.d/99-vm-zram-parameters.conf"

echo "vm.swappiness=180\nvm.vfs_cache_pressure=100" | sudo tee "$SYSCTL_FILE" > /dev/null
sudo sysctl --system

# 3. Enable and start the service
sudo systemctl enable --now zram-swap.service
