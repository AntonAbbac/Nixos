#!/usr/bin/env bash
# usage: sudo bash install.sh [/dev/disk]
set -euo pipefail

die() { echo "error: $*" >&2; exit 1; }

export NIX_CONFIG="experimental-features = nix-command flakes
extra-substituters = https://noctalia.cachix.org
extra-trusted-public-keys = noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="

SELF=$(readlink -f "$0")
command -v git >/dev/null || exec nix shell nixpkgs#git -c bash "$SELF" "$@"
cd "$(dirname "$SELF")"

[[ $EUID -eq 0 ]] || die "run with sudo"
[[ -d /sys/firmware/efi ]] || die "boot the USB drive in UEFI mode"
HOST=desktop

DISK=${1:-}
if [[ -z $DISK ]]; then
  # internal disks only: skip USB, removable and read-only devices
  mapfile -t found < <(lsblk -dnpo NAME,TYPE,RM,RO,TRAN |
    awk '$2=="disk" && $3==0 && $4==0 && $5!="usb" && $1!~/zram/ {print $1}')
  [[ ${#found[@]} -eq 1 ]] || die "found ${#found[@]} disks (${found[*]}); pass the disk as an argument"
  DISK=${found[0]}
fi
[[ -b $DISK ]] || die "$DISK does not exist"

# duplicate labels on another disk could make boot mount the wrong partition
if lsblk -rnpo PKNAME,LABEL | awk -v d="$DISK" '$1!=d && ($2=="boot" || $2=="nixos")' | grep -q .; then
  die "another disk already has a partition labeled boot or nixos"
fi

lsblk -o NAME,SIZE,MODEL,LABEL "$DISK"
read -rp "EVERYTHING on $DISK will be erased. Type ERASE: " ok
[[ $ok == ERASE ]] || die "cancelled"

echo "Password for anton and miraven:"
HASH=$(nix run nixpkgs#mkpasswd -- -m yescrypt)

ln -sfn "$DISK" /dev/disk/frost-target
nix run github:nix-community/disko/latest -- --mode destroy,format,mount --flake ".#$HOST"

install -d -m 700 /mnt/etc/secrets
(umask 077; printf '%s\n' "$HASH" >/mnt/etc/secrets/password)

mkdir -p /mnt/etc/Nixos
cp -a . /mnt/etc/Nixos/
chown -R root:root /mnt/etc/Nixos
nixos-install --flake "/mnt/etc/Nixos#$HOST" --no-root-passwd
nixos-enter --root /mnt -c 'chown -R anton:users /etc/Nixos'

echo "Done. Remove the USB drive and reboot."
