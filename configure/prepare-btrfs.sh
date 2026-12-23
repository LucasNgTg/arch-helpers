#!/bin/sh
set -e

# Usage: sh ./configure/prepare-btrfs.sh /dev/nvme0n1p2
if [ -z "$1" ]; then
    echo "Usage: $0 <partition>"
    exit 1
fi

LUKS_PART="$1"
MAP_NAME="cryptroot"
BTRFS_DEV="/dev/mapper/$MAP_NAME"

# 2. Encryption
echo "--- Step 2: Encrypting partition $LUKS_PART ---"
sudo cryptsetup luksFormat "$LUKS_PART"
sudo cryptsetup open "$LUKS_PART" "$MAP_NAME"

# 3. Formatting
echo "--- Step 3: Formatting Btrfs on $BTRFS_DEV ---"
sudo mkfs.btrfs -L ARCH "$BTRFS_DEV"
sudo mount "$BTRFS_DEV" /mnt

# 4. Creating Subvolumes
echo "--- Step 4: Creating Btrfs subvolumes ---"
cd /mnt
sudo btrfs subvolume create @
sudo btrfs subvolume create @home
sudo btrfs subvolume create @tmp
sudo btrfs subvolume create @var_log
sudo btrfs subvolume create @var_cache
sudo btrfs subvolume create @var_lib_flatpak
sudo btrfs subvolume create @var_lib_libvirt
sudo btrfs subvolume create @srv
sudo btrfs subvolume create @opt
sudo btrfs subvolume create @usr_local
sudo btrfs subvolume create @snapshots
cd /
sudo umount /mnt

# 5. Mounting Subvolumes
echo "--- Step 5: Mounting subvolumes to /mnt ---"
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@ "$BTRFS_DEV" /mnt
sudo mkdir -p /mnt/{home,tmp,var/log,var/cache,var/lib/flatpak,var/lib/libvirt,srv,opt,usr/local,.snapshots}

sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@home "$BTRFS_DEV" /mnt/home
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@tmp "$BTRFS_DEV" /mnt/tmp
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@var_log "$BTRFS_DEV" /mnt/var/log
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@var_cache "$BTRFS_DEV" /mnt/var/cache
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@var_lib_flatpak "$BTRFS_DEV" /mnt/var/lib/flatpak
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@var_lib_libvirt "$BTRFS_DEV" /mnt/var/lib/libvirt
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@srv "$BTRFS_DEV" /mnt/srv
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@opt "$BTRFS_DEV" /mnt/opt
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@usr_local "$BTRFS_DEV" /mnt/usr/local
sudo mount -o noatime,compress=zstd,space_cache=v2,subvol=@snapshots "$BTRFS_DEV" /mnt/.snapshots

chattr +C /mnt/var/lib/libvirt

echo "--- Subvolumes mounted successfully at /mnt ---"
