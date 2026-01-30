#!/bin/bash
set -e

SWAPFILE="/swapfile"
SWAPSIZE="2G"

# Must be run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

echo "Checking for existing swap..."

if swapon --show | grep -q "$SWAPFILE"; then
  echo "Swap already enabled. Exiting."
  exit 0
fi

if [ ! -f "$SWAPFILE" ]; then
  echo "Creating $SWAPSIZE swap file..."
  fallocate -l "$SWAPSIZE" "$SWAPFILE"
  chmod 600 "$SWAPFILE"
  mkswap "$SWAPFILE"
else
  echo "Swap file already exists."
fi

echo "Enabling swap..."
swapon "$SWAPFILE"

echo "Ensuring swap persists on reboot..."
grep -q "^$SWAPFILE" /etc/fstab || \
sed -i '$a\/swapfile none swap sw 0 0' /etc/fstab

echo "Swap setup complete."
echo "Please run swapon -- show & free -h to confirm your setup."