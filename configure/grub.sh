#!/bin/sh
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <partition>"
    exit 1
fi

BOOT_PARTITION="$1"

grub-install --efi-directory=/boot --bootloader-id=GRUB "$BOOT_PARTITION"
grub-mkconfig -o /boot/grub/grub.cfg
