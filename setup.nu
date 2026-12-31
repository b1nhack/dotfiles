#!/usr/bin/nu

mkdir ~/.config/bat/themes
ln -sf ~/.config/tokyonight.nvim/extras/sublime/tokyonight_night.tmTheme ~/.config/bat/themes/tokyonight_night.tmTheme
bat cache --build

ln -sf ~/.config/eza/eza-themes/themes/tokyonight.yml ~/.config/eza/theme.yml

mkdir ~/.local/share/gnupg
chmod 0700 ~/.local/share/gnupg
ln -sf ~/.config/gnupg/gpg.conf ~/.local/share/gnupg/gpg.conf
ln -sf ~/.config/gnupg/dirmngr.conf ~/.local/share/gnupg/dirmngr.conf

gsettings set org.gnome.desktop.input-sources xkb-options "['caps:escape']"

# rime-ice

ln -sf ~/.config/rime-ice/default.custom.yaml ~/.config/ibus/rime/default.custom.yaml
ln -sf ~/.config/rime-ice/rime_ice.custom.yaml ~/.config/ibus/rime/rime_ice.custom.yaml

# enable multimedia
# https://rpmfusion.org/Configuration
let fedora = rpm -E %fedora | str trim
let free_url = $"https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-($fedora).noarch.rpm"
let nonfree_url = $"https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-($fedora).noarch.rpm"
sudo dnf install $free_url $nonfree_url
sudo dnf config-manager setopt fedora-cisco-openh264.enabled=1

# Gnome Software/KDE Discover
sudo dnf install "rpmfusion-*-appstream-data"
sudo dnf swap ffmpeg-free ffmpeg --allowerasing
sudo dnf install @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin

# Intel GPU
sudo dnf install intel-media-driver

# AMD GPU
sudo dnf install mesa-va-drivers-freeworld
sudo dnf swap mesa-vulkan-drivers mesa-vulkan-drivers-freeworld

# NVIDIA GPU
sudo dnf install libva-nvidia-driver
