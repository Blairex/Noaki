#!/bin/bash
B='\033[1;36m'; G='\033[1;32m'; Y='\033[1;33m'; N='\033[0m'

clear
command -v neofetch >/dev/null && neofetch
echo
echo -e "${B}  ╔══════════════════════════════════╗${N}"
echo -e "${B}  ║      󰚰  SYSTEM UPDATE STARTED    ║${N}"
echo -e "${B}  ╚══════════════════════════════════╝${N}"
echo
echo -e "${Y}  Enter your password to continue...${N}"
sudo -v || exit 1

echo
echo -e "${B}  [1/2] Pacman + AUR (yay)${N}"
yay -Syu

echo
echo -e "${B}  [2/2] Flatpak${N}"
flatpak update -y

echo
echo -e "${G}  ✔ All updates finished!${N}"
echo
read -p "  Press Enter to close..."
pkill -RTMIN+8 waybar
