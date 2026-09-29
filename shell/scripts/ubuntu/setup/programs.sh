#!/usr/bin/env bash

set -euo pipefail
IFS=$'\n\t'

#------------------------------------------------
# Script: programs.sh
# Purpose: install default programs new ubuntu/kubuntu install
# Usage: ./setup/programs.sh
#------------------------------------------------

# deb applications (official repos)
official_deb_pkgs=(
  # GUI
  kitty

  # CLI
  mise
)

# snap applications (extra repos)
official_snap_pkgs=(
  thunderbird
  brave
  nvim
  whatsie
)

set -x

# check if running as root
if [[ "$EUID" -ne 0 ]]; then
  echo "this script must be run as root (e.g., with sudo)."
  exit 1
fi

echo "installing deb packages via apt..."
sudo apt install -y "${official_deb_pkgs[@]}"

echo "installing snap packages via snap..."
sudo snap install "${official_snap_pkgs[@]}"

echo "removing unwanted deb packages"
sudo apt autoremove --purge -y

echo "removing outdated/unwanted snap packages"
sudo snap list --all | awk '/disabled/{print $1, $3}' |
  while read snapname revision; do
    sudo snap remove "$snapname" --revision="$revision"
  done

echo "performing full system update"
sudo apt upgrade -y

echo "installation and full system upgrade complete"
