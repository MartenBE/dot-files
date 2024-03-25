#!/usr/bin/env bash

# RPM Fusion

sudo dnf install \
    https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
    https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

# DNF packages

sudo dnf install \
    bat \
    black \
    clang \
    clang-tools-extra \
    duf \
    eza \
    fd-find \
    filezilla \
    firefox \
    gcc \
    g++ \
    git \
    git-delta \
    gromit-mpx \
    hexedit \
    htop \
    java-latest-openjdk \
    java-latest-openjdk-devel \
    kamoso \
    keepassxc \
    libreoffice \
    lm_sensors \
    meld \
    ncdu \
    neovim \
    nextcloud \
    nextcloud-client-dolphin \
    nmap \
    nodejs \
    powerline \
    python3-neovim \
    python3-pip \
    ripgrep \
    shellcheck \
    steam \
    tcpdump \
    thunderbird \
    tmux \
    vlc \
    VirtualBox \
    wine \
    wireshark \
    yt-dlp \

# Hack font

sudo dnf copr enable zawertun/hack-fonts
sudo dnf install hack-fonts

# Flatpaks

sudo dnf install flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install flathub \
    com.spotify.Client \
    com.discordapp.Discord \
    im.riot.Riot \
    com.github.iwalton3.jellyfin-media-player \
    rest.insomnia.Insomnia \
    org.geogebra.GeoGebra \
    com.github.johnfactotum.Foliate \
    com.jgraph.drawio.desktop \

# VS Code

sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
sudo dnf install code

# Vivaldi

sudo dnf config-manager --add-repo https://repo.vivaldi.com/archive/vivaldi-fedora.repo
sudo dnf install vivaldi-stable
sudo rm /etc/yum.repos.d/vivaldi.repo

# Docker

sudo dnf remove docker \
    docker-client \
    docker-client-latest \
    docker-common \
    docker-latest \
    docker-latest-logrotate \
    docker-logrotate \
    docker-selinux \
    docker-engine-selinux \
    docker-engine
sudo dnf config-manager --add-repo https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker

echo "All done ..."

