#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed python-evdev python-parsedatetime python-pint python-pip python-platformdirs python-pytz python-setuptools python-six python-sympy python-uv

yay -S --noconfirm --needed python-htmlentities python-simpleeval
