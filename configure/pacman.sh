#!/bin/sh
set -e

if ! grep -q '^Color$' /etc/pacman.conf; then
  sudo sed -i 's/^#Color$/Color/' /etc/pacman.conf
  if ! grep -q '^Color$' /etc/pacman.conf; then
    sudo sed -i '/^\[options\]/a Color' /etc/pacman.conf
  fi
fi


sudo sed -i '/^#\[multilib\]/,/^#Include = \/etc\/pacman\.d\/mirrorlist/ s/^#//' /etc/pacman.conf
