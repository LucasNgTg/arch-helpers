#!/bin/sh
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <disk>"
    exit 1
fi

DISK="$1"

grub-install --efi-directory=/boot --bootloader-id=GRUB "$DISK"
grub-mkconfig -o /boot/grub/grub.cfg
