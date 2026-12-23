#!/bin/sh
set -e

# 1. Initialize Snapper config for root
# We assume /.snapshots is already created as a Btrfs subvolume and mounted
# according to your planned scheme and /etc/fstab.
if [ ! -f /etc/snapper/configs/root ]; then
    # Create the Snapper configuration
    sudo snapper -c root create-config /
fi

# 2. Permissions (as requested: 750, a+rx for world, owner wheel)
sudo chmod 750 /.snapshots
sudo chmod a+rx /.snapshots
sudo chown :wheel /.snapshots

# 3. Configure Snapper
# Enable wheel group to manage snapshots
sudo sed -i 's/ALLOW_GROUPS=""/ALLOW_GROUPS="wheel"/' /etc/snapper/configs/root

# Snapshot retention policy
sudo snapper -c root set-config "TIMELINE_CLEANUP=yes"
sudo snapper -c root set-config "TIMELINE_LIMIT_HOURLY=5"
sudo snapper -c root set-config "TIMELINE_LIMIT_DAILY=7"
sudo snapper -c root set-config "TIMELINE_LIMIT_WEEKLY=0"
sudo snapper -c root set-config "TIMELINE_LIMIT_MONTHLY=0"
sudo snapper -c root set-config "TIMELINE_LIMIT_YEARLY=0"

# 4. Enable Snapper timers
sudo systemctl enable --now snapper-timeline.timer
sudo systemctl enable --now snapper-cleanup.timer

# 5. GRUB-BTRFS integration
if [ -f /usr/bin/grub-btrfsd ]; then
    sudo systemctl enable --now grub-btrfsd
fi
