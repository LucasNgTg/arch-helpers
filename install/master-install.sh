#!/bin/sh
set -e

sh ./install/base.sh
sh ./install/intel.sh
sh ./install/yay.sh

sh ./install/nvidia.sh
sh ./install/desktop.sh
sh ./install/terminal.sh
sh ./install/python.sh
sh ./install/utils.sh
sh ./install/dev.sh
sh ./install/apps.sh
sh ./install/fonts.sh
sh ./install/wiki.sh
sh ./install/scholar.sh
