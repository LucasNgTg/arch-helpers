#!/bin/sh
set -e

sudo pacman -S --noconfirm --needed flatpak vlc vlc-plugin-ffmpeg

sudo flatpak install --user flathub net.ankiweb.Anki com.discordapp.Discord org.gimp.GIMP org.inkscape.Inkscape com.obsproject.Studio md.obsidian.Obsidian org.kde.okular de.haeckerfelix.Shortwave com.valvesoftware.Steam org.libreoffice.LibreOffice com.atlauncher.ATLauncher net.blockbench.Blockbench org.musescore.MuseScore com.spotify.Client org.localsend.localsend_app

yay -S --noconfirm --needed ulauncher zen-browser-bin
