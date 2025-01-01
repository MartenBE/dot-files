#!/usr/bin/env bash

set -e

# RPM Fusion

sudo dnf --assumeyes install \
    "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
    "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"

# DNF packages

sudo dnf --assumeyes install \
    bat \
    black \
    btop \
    cascadia-code-fonts \
    clang \
    clang-tools-extra \
    cmatrix \
    duf \
    eza \
    fastfetch \
    fd-find \
    filezilla \
    firefox \
    foliate \
    fzf \
    gcc \
    g++ \
    git \
    git-delta \
    git-lfs \
    gromit-mpx \
    hexyl \
    htop \
    httpie \
    iotop \
    java-latest-openjdk \
    java-latest-openjdk-devel \
    jetbrains-mono-fonts \
    jq \
    kamoso \
    keepassxc \
    lm_sensors \
    lnav \
    mangohud \
    meld \
    ncdu \
    neovim \
    nethogs \
    nextcloud-client-dolphin \
    nmap \
    nodejs \
    openrgb \
    picocom \
    pre-commit \
    python3-neovim \
    python3-pip \
    ripgrep \
    shellcheck \
    speedtest-cli \
    steam \
    stow \
    tcpdump \
    tealdeer \
    thefuck \
    tmux \
    uv \
    VirtualBox \
    wine \
    wireshark \
    yamllint \
    yacreader \
    yakuake \
    yt-dlp \
    zint-qt \
    zoxide \

# Node packages

sudo npm install --global prettier
sudo npm install --global prettier-plugin-java
sudo npm install --global markdownlint-cli2

# Pip packages

uv tool install ski-lint
uv tool install subliminal
uv tool install ffsubsync
uv tool install markitdown

# Hack font

sudo dnf --assumeyes copr enable zawertun/hack-fonts
sudo dnf --assumeyes install hack-fonts

# Flatpaks

sudo dnf --assumeyes install flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install flathub \
    com.discordapp.Discord \
    com.github.iwalton3.jellyfin-media-player \
    com.spotify.Client \
    org.videolan.VLC \
    im.riot.Riot \
    io.missioncenter.MissionCenter \
    org.videolan.VLC \

# VS Code

sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
if [ ! -f "/etc/yum.repos.d/vscode.repo" ]
then
    sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
    sudo dnf --assumeyes install code
fi

# Vivaldi

if [ ! -f "/etc/yum.repos.d/vivaldi-fedora.repo" ]
then
    sudo dnf --assumeyes config-manager addrepo --from-repofile=https://repo.vivaldi.com/archive/vivaldi-fedora.repo
    sudo dnf --assumeyes install vivaldi-stable
fi

# Docker

if [ ! -f "/etc/yum.repos.d/docker-ce.repo" ]
then
    sudo dnf --assumeyes remove \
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
    sudo dnf --assumeyes config-manager addrepo --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo
    sudo dnf --assumeyes install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    sudo systemctl enable --now docker
fi

# Starship

sudo dnf copr --assumeyes enable atim/starship
sudo dnf --assumeyes install starship

# HashiCorp (vagrant, terraform, ...)

sudo sudo dnf --assumeyes config-manager addrepo --from-repofile=https://rpm.releases.hashicorp.com/fedora/hashicorp.repo

# OnlyOffice

if [ ! -f "/etc/yum.repos.d/onlyoffice.repo" ]
then
    sudo dnf --assumeyes install https://download.onlyoffice.com/install/desktop/editors/linux/onlyoffice-desktopeditors.x86_64.rpm
    sudo dnf --assumeyes install onlyoffice-desktopeditors
fi

# WezTerm

sudo dnf copr --assumeyes enable wezfurlong/wezterm-nightly
sudo dnf --assumeyes install wezterm

# Github CLI for copilot

sudo dnf config-manager addrepo --from-repofile=https://cli.github.com/packages/rpm/gh-cli.repo
sudo dnf install gh --repo gh-cli

# https://discussion.fedoraproject.org/t/after-upgrading-to-kernel-6-12-virtualbox-fails-to-start/139896/9
sudo grubby --update-kernel=ALL --args="kvm.enable_virt_at_load=0"


echo "All done ..."

