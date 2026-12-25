#!/bin/zsh

mkdir -p ~/.config/fsh
ln -sf ~/.config/zsh/plugins/tokyonight.zsh-fsh/themes/tokyonight-night.ini ~/.config/fsh/tokyonight-night.ini
# fast-theme XDG:tokyonight-night

mkdir -p ~/.config/bat/themes
ln -sf ~/.config/tokyonight.nvim/extras/sublime/tokyonight_night.tmTheme ~/.config/bat/themes/tokyonight_night.tmTheme
bat cache --build

ln -sf ~/.config/zsh/.zshenv ~/.zshenv

mkdir -p ~/.local/share/gnupg
chmod 0700 ~/.local/share/gnupg
ln -sf ~/.config/gnupg/gpg.conf ~/.local/share/gnupg/gpg.conf
ln -sf ~/.config/gnupg/gpg-agent.conf ~/.local/share/gnupg/gpg-agent.conf
ln -sf ~/.config/gnupg/dirmngr.conf ~/.local/share/gnupg/dirmngr.conf

ln -sf ~/.config/eza/eza-themes/themes/tokyonight.yml ~/.config/eza/theme.yml

gsettings set org.gnome.desktop.input-sources xkb-options "['caps:escape']"

ln -sf ~/.config/rime-ice/ ~/.local/share/fcitx5/rime

# enable multimedia
# https://rpmfusion.org/Configuration
sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
sudo dnf config-manager setopt fedora-cisco-openh264.enabled=1

# Gnome Software/KDE Discover
sudo dnf install rpmfusion-\*-appstream-data
sudo dnf swap ffmpeg-free ffmpeg --allowerasing
sudo dnf install @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin

# Intel GPU
sudo dnf install intel-media-driver

# AMD GPU
sudo dnf install mesa-va-drivers-freeworld
sudo dnf swap mesa-vulkan-drivers{,-freeworld}

# NVIDIA GPU
sudo dnf install libva-nvidia-driver
