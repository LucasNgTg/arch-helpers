#!/bin/sh
set -e

printf 'ArchLinux\n' | sudo tee /etc/hostname > /dev/null

if ! grep -q '127.0.1.1.*ArchLinux' /etc/hosts; then
  printf '127.0.0.1 localhost\n::1 localhost\n127.0.1.1 ArchLinux.localdomain ArchLinux\n' | sudo tee -a /etc/hosts > /dev/null
fi
