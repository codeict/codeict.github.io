#!/bin/bash
# asus-tuf bootstrap: unpack the setup kit stored on the Ubuntu installer partition, then run it.
set -e
P=$(lsblk -lnpo NAME,FSTYPE | awk '$2=="iso9660" && $1 ~ /nvme/ {print $1; exit}')
if [ -z "$P" ]; then echo "Installer partition not found:"; lsblk -o NAME,FSTYPE,SIZE,LABEL; exit 1; fi
echo "Setup kit on $P"
sudo dd if="$P" bs=1M skip=7168 count=1 status=none | head -c 2363 | tar -xz -C "$HOME"
exec bash "$HOME/setup-asus.sh" < /dev/tty
