#!/bin/sh
set -e

CONF_PATH="/etc/pacman.conf"

if ! grep -q '^Color$' "$CONF_PATH"; then
  sudo sed -i 's/^#Color$/Color/' "$CONF_PATH"
  if ! grep -q '^Color$' "$CONF_PATH"; then
    sudo sed -i '/^\[options\]/a Color' "$CONF_PATH"
  fi
fi

PARALLEL=4

sudo sed -i '/^#\[multilib\]/,/^#Include = \/etc\/pacman\.d\/mirrorlist/ s/^#//' "$CONF_PATH"

if ! grep -q "^ParallelDownloads = $PARALLEL" "$CONF_PATH"; then
  sudo sed -i "s/^#ParallelDownloads = [0-9]*$/ParallelDownloads = $PARALLEL/" "$CONF_PATH"

  if ! grep -q "^ParallelDownloads = $PARALLEL" "$CONF_PATH"; then
    sudo sed -i "s/^ParallelDownloads = [0-9]*$/ParallelDownloads = $PARALLEL/" "$CONF_PATH"
  fi

  if ! grep -q "^ParallelDownloads = $PARALLEL" "$CONF_PATH"; then
    sudo sed -i "/^Color$/a ParallelDownloads = $PARALLEL" "$CONF_PATH"
  fi
fi

sudo pacman -Sy --noconfirm
