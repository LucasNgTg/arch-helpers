#!/bin/sh
set -e

DIR=$(cd $(dirname "$0") && pwd)
PKGS_DIR="$DIR/packages"

# Temporary files to collect packages
PACK_FILE=$(mktemp)
AUR_FILE=$(mktemp)
FLAT_FILE=$(mktemp)

trap 'rm -f "$PACK_FILE" "$AUR_FILE" "$FLAT_FILE"' EXIT

# Function to collect packages from files
collect_packages() {
    suffix="$1"
    target_file="$2"
    shift 2
    for group in "$@"; do
        file="$PKGS_DIR/$suffix$group.txt"
        if [ -f "$file" ]; then
            cat "$file" >> "$target_file"
        fi
    done
}

# Collect all package categories
collect_packages "" "$PACK_FILE" base intel nvidia desktop terminal python utils dev apps fonts wiki scholar
collect_packages "aur/" "$AUR_FILE" apps dev fonts nvidia python scholar terminal utils
collect_packages "flatpak/" "$FLAT_FILE" apps

# Install yay first
sh "$DIR/yay.sh"

# Install official packages
if [ -s "$PACK_FILE" ]; then
    xargs -a "$PACK_FILE" sudo pacman -S --noconfirm --needed
fi

# Install AUR packages
if [ $EUID -ne 0 ] && [ -s "$AUR_FILE" ]; then
    xargs -a "$AUR_FILE" yay -S --noconfirm --needed
fi

# Install Flatpaks
if [ $EUID -ne 0 ] && [ -s "$FLAT_FILE" ]; then
    flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    xargs -a "$FLAT_FILE" flatpak install --user flathub -y
fi
