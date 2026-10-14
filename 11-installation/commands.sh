# 11 · Installation — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
# The "⚠ CAUTION" lines repeat the book's boxes: the command that
# follows can erase a disk or data. Reread the box first.

## The workstation: real or virtual?

virt-install \
    --name workshop \
    --memory 8192 --vcpus 4 \
    --disk size=60,format=qcow2,bus=virtio \
    --cdrom latest-nixos-minimal-x86_64-linux.iso \
    --boot uefi \
    --osinfo generic


## Preparing the disk, with your eyes open

# ⚠ CAUTION (book): Everything that follows wipes the target disk
# — as root
parted /dev/vda -- mklabel gpt
parted /dev/vda -- mkpart ESP fat32 1MB 1GB
parted /dev/vda -- set 1 esp on
parted /dev/vda -- mkpart cryptroot 1GB -8GB
parted /dev/vda -- mkpart swap linux-swap -8GB 100%

cryptsetup luksFormat /dev/disk/by-partlabel/cryptroot
cryptsetup open /dev/disk/by-partlabel/cryptroot root

mkfs.fat -F 32 -n BOOT /dev/disk/by-partlabel/ESP
mkfs.ext4 -L nixos /dev/mapper/root
mount /dev/disk/by-label/nixos /mnt
mkdir -p /mnt/boot
mount -o umask=077 /dev/disk/by-label/BOOT /mnt/boot


## Reading what the machine writes

# — as root
nixos-generate-config --root /mnt


## nixos-install, and the first awakening

# — as root
nixos-install

nixos-enter --root /mnt -c 'passwd camille'
poweroff

# — prompt $
nixos-version
hostname
swapon --show


## Generation 2: the first move

htop

sudo nano /etc/nixos/configuration.nix

sudo nixos-rebuild switch

htop

nixos-rebuild list-generations
