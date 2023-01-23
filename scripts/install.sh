#!/usr/bin/env bash

# RPM Fusion

sudo dnf install \
    https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
    https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

# DNF packages

sudo dnf install \
    bat \
    btop \
    fd-find \
    filezilla \
    firefox \
    hexedit \
    htop \
    java-latest-openjdk \
    java-latest-openjdk-devel \
    kamoso \
    keepassxc \
    libreoffice \
    meld \
    neovim \
    nextcloud-client \
    nextcloud-client-dolphin \
    powerline \
    shellcheck \
    steam \
    thunderbird \
    tmux \
    vlc \

# Hack font

sudo dnf copr enable zawertun/hack-fonts
sudo dnf install hack-fonts

# Flatpaks

sudo dnf install flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install flathub com.spotify.Client
flatpak install flathub com.discordapp.Discord
flatpak install flathub im.riot.Riot
flatpak install flathub com.github.iwalton3.jellyfin-media-player
flatpak install flathub rest.insomnia.Insomnia
flatpak install flathub org.geogebra.GeoGebra

# VS Code

sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
sudo dnf install code

# Vivaldi

sudo dnf config-manager --add-repo https://repo.vivaldi.com/archive/vivaldi-fedora.repo
sudo dnf install vivaldi-stable
