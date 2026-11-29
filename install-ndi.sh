#!bin/bash
set -euo pipefail

# Install OBS, Avahi/mDNS, and build dependencies
sudo pacman -Syu --needed obs-studio avahi nss-mdns simde

# Install NDI 6 runtime and DistroAV plugin from AUR
paru -S --needed --mflags "--skipchecksums" ndi-sdk distroav

# Enable Avahi mDNS discovery daemon
sudo systemctl enable --now avahi-daemon.service

# Open mDNS and NDI ports in UFW firewall
if command -v ufw &>/dev/null; then
  sudo ufw allow 5353/udp comment "mDNS / Avahi NDI discovery"
  sudo ufw allow 5959:5990/tcp comment "NDI control and streams"
  sudo ufw allow 5959:5990/udp comment "NDI media transport"
  sudo ufw reload
fi

echo "NDI setup complete! Launch OBS and check Sources > NDI™ Source."
