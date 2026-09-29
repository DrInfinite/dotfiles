#!/usr/bin/env bash

# Optional dependencies not installed for each installed package
# Requires root or user with apt/dpkg permissions

set -x

# Get list of installed packages
packages=$(dpkg -l | awk '/^ii/ {print $2}')

echo "Checking optional dependencies not installed..."
echo "================================================"

for pkg in $packages; do
  # Get Suggests: line
  suggests=$(apt-cache show "$pkg" 2>/dev/null | grep "^Suggests:" | tr ',' '\n' | tr -d ' ')

  # Skip if no suggests
  if [ -z "$suggests" ]; then
    continue
  fi

  # Check which suggests are not installed
  for suggest_pkg in $suggests; do
    # Skip if package not found or empty
    [ -z "$suggest_pkg" ] && continue

    # Check if package is installed (ii status in dpkg -l)
    if ! dpkg -l "$suggest_pkg" 2>/dev/null | grep -q "^ii  $suggest_pkg"; then
      echo "Package: $pkg"
      echo "  Missing optional: $suggest_pkg"
    fi
  done
done

echo "================================================"
echo "Done."
