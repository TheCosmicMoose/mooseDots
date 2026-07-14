#!/bin/bash

#print the logo

print_logo() {
	cat << "EOF"

 ___            ___␍
/   \          /   \␍
\_   \        /  __/␍
 _\   \      /  /__␍
 \___  \____/   __/␍
     \_       _/␍
       | @ @  \_␍
       |␍
     _/     /\␍
    /o)  (o/\ \_␍  CachyOS easy setup script 
    \_____/ /␍	   by: TheCosmicMoose
      \____/␍

EOF
}

clear
print_logo

#exit on any error
set -e
#source install functions
source functions.sh

#Source the Package List
source moosedots.packages

# Ensure system is up to date

echo "Updating system..."
sudo pacman -Syu --noconfirm

#Install System Utilities and Dependencies
echo "Installing System Utilities..."
install_packages "${SYS_UTILS[@]}"

#Install apps used for DE
echo "Installing Hyprland Destop Environment..."
install_packages "${HYPR_DE[@]}"
install_packages_aur "${HYPR_AUR[@]}"

#Install Cachyos Gaming Packages
echo "Installing CachyOS Gaming Packages..."
install_packages "${CACHY_PACKS[@]}"

#Install other apps
echo "Installing other applications..."
install_packages "${APPS[@]}"
install_packages_aur "${APPS_AUR[@]}"

#Enable Services
echo "Configuring Services..."

 echo "Configuring services..."
  for service in "${SERVICES[@]}"; do
    if ! systemctl is-enabled "$service" &> /dev/null; then
      echo "Enabling $service..."
      sudo systemctl enable "$service"
    else
      echo "$service is already enabled"
    fi
  done

sudo cp -r ~/mooseDots/etc/greetd/config.toml /etc/greetd/config.toml
cp -r ~/mooseDots/Dots/. ~/.config


echo "Install Complete"
