#!/bin/sh
set -e

# 1. Install necessary packages
sudo pacman -S --noconfirm --needed mesa lib32-mesa

# 2. Early KMS for Nouveau
if ! grep -q 'nouveau' /etc/mkinitcpio.conf; then
    sudo sed -i 's/^MODULES=(\(.*\))/MODULES=(nouveau \1)/' /etc/mkinitcpio.conf
    sudo mkinitcpio -P
fi

# 3. Kernel parameters for GRUB
if ! grep -q 'nouveau.modeset=1' /etc/default/grub; then
    sudo sed -i 's/GRUB_CMDLINE_LINUX_DEFAULT="\(.*\)"/GRUB_CMDLINE_LINUX_DEFAULT="\1 nouveau.modeset=1"/' /etc/default/grub
    sudo grub-mkconfig -o /boot/grub/grub.cfg
fi

# 4. Environment variables for Wayland/Hyprland on Nouveau
# Using tee -a with grep check for idempotency
if ! grep -q '^WLR_NO_HARDWARE_CURSORS=1' /etc/environment; then
    echo "WLR_NO_HARDWARE_CURSORS=1" | sudo tee -a /etc/environment > /dev/null
fi
