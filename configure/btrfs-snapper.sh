#!/bin/sh
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <name>"
    exit 1
fi

NAME="$1"

if [ ! -f /etc/snapper/configs/root ]; then
    sudo snapper -c root create-config /
fi

sudo chmod 750 /.snapshots
sudo chmod a+rx /.snapshots
sudo chown :wheel /.snapshots

sudo sed -i "s/ALLOW_USERS=\"\"/ALLOW_USERS=\"$NAME\"/" /etc/snapper/configs/root

sudo snapper -c root set-config "TIMELINE_CLEANUP=yes"
sudo snapper -c root set-config "TIMELINE_LIMIT_HOURLY=5"
sudo snapper -c root set-config "TIMELINE_LIMIT_DAILY=7"
sudo snapper -c root set-config "TIMELINE_LIMIT_WEEKLY=0"
sudo snapper -c root set-config "TIMELINE_LIMIT_MONTHLY=0"
sudo snapper -c root set-config "TIMELINE_LIMIT_YEARLY=0"

sudo systemctl enable --now snapper-timeline.timer
sudo systemctl enable --now snapper-cleanup.timer

if [ -f /usr/bin/grub-btrfsd ]; then
    sudo systemctl enable --now grub-btrfsd
fi
