#!/usr/bin/env bash

set -e

# RPM Fusion

sudo dnf -y install \
    https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
    https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

# DNF packages

sudo dnf -y install \
    bat \
    black \
    clang \
    clang-tools-extra \
    cmatrix \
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
    jq \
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
    picocom \
    python3-neovim \
    python3-pip \
    ripgrep \
    shellcheck \
    speedtest-cli \
    steam \
    tcpdump \
    tldr \
    thunderbird \
    tmux \
    vlc \
    VirtualBox \
    wine \
    wireshark \
    yamllint \
    yt-dlp \

# Node packages

sudo npm install --global prettier
sudo npm install --global markdownlint-cli2

# Hack font

sudo dnf -y copr enable zawertun/hack-fonts
sudo dnf -y install hack-fonts

# Flatpaks

sudo dnf -y install flatpak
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
if ! [ -f "/etc/yum.repos.d/vscode.repo" ]; then
    sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
fi
sudo dnf -y install code

# Vivaldi

sudo dnf -y config-manager --add-repo https://repo.vivaldi.com/archive/vivaldi-fedora.repo
sudo dnf -y install vivaldi-stable
sudo rm /etc/yum.repos.d/vivaldi.repo

# Docker

sudo dnf -y remove \
    docker \
    docker-client \
    docker-client-latest \
    docker-common \
    docker-latest \
    docker-latest-logrotate \
    docker-logrotate \
    docker-selinux \
    docker-engine-selinux \
    docker-engine
sudo dnf -y config-manager --add-repo https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf -y install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker

echo "All done ..."

