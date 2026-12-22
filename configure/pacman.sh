#!/bin/sh

sudo sed -i '/^\[options\]/a Color\nILoveCandy' /etc/pacman.conf

sudo sed -i '/^#\[multilib\]/,/^#Include = \/etc\/pacman\.d\/mirrorlist/ s/^#//' /etc/pacman.conf
