#!/usr/bin/env bash

set -euo pipefail
IFS=$'\n\t'

#------------------------------------------------
# Script: zsh.sh
# Purpose: setup zsh on a new ubuntu/kubuntu install
# Usage: ./setup/zsh.sh
#------------------------------------------------

set -x

# check if running as root
if [[ "$EUID" -ne 0 ]]; then
  echo "this script must be run as root (e.g., with sudo)."
  exit 1
fi

# install zsh if not installed
if ! command -v zsh &>/dev/null; then
  echo "Installing zsh..."
  sudo apt install zsh
fi

# set zsh as default shell
if [ "$SHELL" != "$(which zsh)" ]; then
  chsh -s "$(which zsh)"
fi

echo "zsh setup complete. Restart your system to apply changes."
