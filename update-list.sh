#!/bin/sh
set -e

touch packages.txt aur.txt

new_pkgs=$(pacman -Qneq | sed 's/^/-/' | grep -v -x -F -f packages.txt | sed 's/^-//' || true)
if [ -n "$new_pkgs" ]; then
  printf '\n%s\n' "$new_pkgs" >> packages.txt
fi

new_aur=$(pacman -Qmeq | sed 's/^/-/' | grep -v -x -F -f aur.txt | sed 's/^-//' || true)
if [ -n "$new_aur" ]; then
  printf '\n%s\n' "$new_aur" >> aur.txt
fi
