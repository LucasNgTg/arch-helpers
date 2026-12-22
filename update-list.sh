#!/bin/sh

pacman -Qneq | grep -v -x- -F -f packages.txt >> packages.txt

pacman -Qmeq | grep -v -x- -F -f aur.txt >> aur.txt
