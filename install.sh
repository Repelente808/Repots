#!/bin/bash

echo "Installing Dependencies..."
sudo pacman -S --needed --noconfirm base-devel git

if ! command -v yay &> /dev/null; then
    echo "Installing yay..."
    git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
    cd /tmp/yay-bin
    makepkg -si --noconfirm
    cd -
else
    echo "yay is already installed."
fi 

PACKETS_PACMAN=$(cat <<EOF | awk '$1 !~ /^#/ {print $1}'
# PACMAN
    hyprpm
    kitty
    adw-gtk-theme
    swayosd
    btop
    power-profiles-daemon
    brightnessctl
    wtype
    speech-dispatcher
    starship
    less
    unzip
    unrar
    base-devel
    dkms
    cmake
    fastfetch
    fish
    tesseract-data-eng
    git
    grim
    hyprlock
    hypridle
    hyprpolkitagent
    hyprpicker
    imagemagick
    libnotify
    ncdu
    noto-fonts
    noto-fonts-emoji
    pavucontrol
    qt5-wayland
    qt5ct
    qt6-wayland
    qt6ct
    rofi
    rofi-emoji
    satty
    slurp
    swaync
    awww
    ttf-bitstream-vera
    ttf-dejavu
    ttf-jetbrains-mono-nerd
    ttf-liberation
    ttf-nerd-fonts-symbols
    uwsm
    waybar
    wget
    wl-clipboard
    tesseract
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland
    xdg-utils
    cliphist
    xsettingsd
    zram-generator
EOF
)

echo "Starting pacman package installation..."
sudo pacman -Syu --needed --noconfirm $PACKETS_PACMAN
clear

PACKETS_AUR=$(cat <<EOF | awk '$1 !~ /^#/ {print $1}'
    otf-monocraft
    grimblast-git
    hyprlax-bin
    matugen-bin
    wttrbar-bin
    wlogout
    bibata-cursor-theme-bin
    ttf-google-sans
EOF
)
echo "Starting yay package installation..."
yay -S --needed --noconfirm $PACKETS_AUR

echo "Installing Repots..."
cp -rf home/* home/.[!.]* home/..?* "$HOME/"
chmod +x "$HOME/.config/waybar/alternatives/FloatingTopCenter/FloatingTopCenter.sh"
chmod +x "$HOME/.config/scripts/screenshot.sh"
chmod +x "$HOME/.config/wlogout/wlogout.sh"
chmod +x "$HOME/.config/swaync/power.sh"
chmod +x "$HOME/.config/scripts/changeopacity.sh"
chmod +x "$HOME/.config/scripts/disableanimations.sh"
chmod +x "$HOME/.config/scripts/SwayNCPosition.sh"
chmod +x "$HOME/.config/scripts/RofiThemeChanger.sh"
chmod +x "$HOME/.config/scripts/RofiThemeChanger1.sh"
chmod +x "$HOME/.config/scripts/DisableBlur.sh"
chmod +x "$HOME/.config/scripts/hypridle.sh"
chmod +x "$HOME/.config/rofi/SystemLooks.sh"
chmod +x "$HOME/.config/scripts/hyprlaxtog.sh"
chmod +x "$HOME/.config/scripts/fontchange.sh"
chmod +x "$HOME/.config/waybar/alternatives/FlatRound/FlatRound.sh"
chmod +x "$HOME/.config/waybar/alternatives/FlatSquare/FlatSquare.sh"
chmod +x "$HOME/.config/waybar/alternatives/FloatingLeft/FloatingLeft.sh"
chmod +x "$HOME/.config/waybar/alternatives/LeftFlat/LeftFlat.sh"
chmod +x "$HOME/.config/waybar/alternatives/RoundFly/RoundFly.sh"
chmod +x "$HOME/.config/waybar/alternatives/RoundSquareFly/RoundSquareFly.sh" 
chmod +x "$HOME/.config/waybar/alternatives/OGStyle/ogstyle.sh"
chmod +x "$HOME/.config/rofi/WaybarStyle.sh" 
chmod +x "$HOME/.config/rofi/nowplaying/nowplaying.sh"
mkdir ~/Wallpapers
mkdir ~/Recordings
clear

echo -n "Want to install optional package? (you can see the list in the install.sh locally or in github, consider installing to have all apps of the keybinds) (y/n): "
read -r OptionalPackage

if [[ "$OptionalPackage" =~ ^[Yy]$ ]]; then
    echo "Installing some apps..."
   sudo pacman -Syu --needed --noconfirm thunar tumbler thunar-archive-plugin ntfsprogs ntfs-3g exfatprogs gnome-calculator gnome-weather gnome-clocks gnome-calendar gvfs-mtp mtpfs gnome-disk-utility
   sudo pacman -Syu --needed --noconfirm ffmpegthumbnailer mousepad vlc vlc-plugin-ffmpeg asciiquarium cmatrix blueman cava font-manager nwg-displays qbittorrent file-roller os-prober
   yay -S --needed --noconfirm vscodium-bin zen-browser-bin pear-desktop-bin vesktop-bin overskride pipes.sh terminal-rain-lightning tty-clock
   echo "Installing Momoisay..."
   git clone https://github.com/Mon4sm/Momoisay.git /tmp/Momoisay
   cd /tmp/Momoisay && yes | sudo sh ./install/linux.sh && cd -
   rm -rf /tmp/Momoisay
else
    echo "Okay, skipping!!"
fi
clear


echo -n "Want to remove some package? (Firefox and Dolphin (kde file explorer)) (y/n): "
read -r RemoveOptionalPackage

if [[ "$RemoveOptionalPackage" =~ ^[Yy]$ ]]; then
    echo "Removing some apps..."
sudo pacman -Rdd  --noconfirm dolphin
sudo pacman -Rs  --noconfirm firefox
else
    echo "Okay, skipping!!"
fi
clear


echo -n "make keyboard layout abnt2? (ignore, just press n, its just me being lazy in INSANE LEVELS) (y/n): "
read -r ChangeKbLayout

if [[ "$ChangeKbLayout" =~ ^[Yy]$ ]]; then
    echo "Changing to abnt2..."

cp ~/.config/optionals/ABNT2Kb/input.lua ~/.config/hypr/

else
    echo "Okay, skipping!! put your kb layout in   ~/.config/hypr/input.lua"
fi
clear


echo -n "Want to install and enable split-monitor-workspaces plugin ? (Only type Y if you have multiple monitors in your setup, and before, search what it actually do) (y/n): "
read -r SplitMW

if [[ "$SplitMW" =~ ^[Yy]$ ]]; then
    echo "Installing..."
sudo pacman -S cmake
hyprpm update
yes | hyprpm add https://github.com/zjeffer/split-monitor-workspaces
hyprpm enable split-monitor-workspaces
cp ~/.config/optionals/DualMonitors/binds.lua ~/.config/hypr/
cp ~/.config/optionals/DualMonitors/hyprland.lua ~/.config/hypr/
hyprpm update
else
    echo "Okay, skipping!!"
fi
clear


echo -n "Want to install and enable ddcutil? (make you capable of changing brightness on hdmi/dp monitors directly through the system, dont do if you're in a laptop) (y/n): "
read -r brightnessUtl

if [[ "$brightnessUtl" =~ ^[Yy]$ ]]; then
    echo "Installing..."
sudo pacman -S --noconfirm ddcutil
sudo modprobe i2c-dev
sudo usermod -aG i2c $USER
else
    echo "Okay, skipping!!"
fi
clear


awww-daemon &
sleep 1
awww img ~/.config/hypr/hyprlock_assets/current_wallpaper.jpg 
echo "now the installer will try to reinstall all the packages again to prevent errors!"
sudo pacman -Syu --needed --noconfirm $PACKETS_PACMAN
yay -S --needed --noconfirm $PACKETS_AUR
unzip ~/.icons/Tela-circle-black.zip -d ~/.icons
clear
rm -rf ~/.config/optionals
sudo rm -rf /var/cache/pacman/pkg/
sudo mkdir -p /var/cache/pacman/pkg/
rm -rf ~/.cache/yay/
echo "Instalation done!"
echo "Please, reboot your system to make everything work properly, if it dont work, probably some package failed to download, just try running the script again after some minutes"
sleep 8
