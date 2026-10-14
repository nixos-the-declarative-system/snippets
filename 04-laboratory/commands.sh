# 04 · The Laboratory — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## What you need and what you can do without

virsh uri
virsh list --all


## Downloading the installation image

sha256sum latest-nixos-minimal-x86_64-linux.iso


## Creating the virtual machine with QEMU/KVM and libvirt

virt-install \
    --name nixos-lab \
    --memory 4096 --vcpus 2 \
    --disk size=20,format=qcow2,bus=virtio \
    --cdrom latest-nixos-minimal-x86_64-linux.iso \
    --osinfo generic


## Installing the laboratory, step by step

sudo -i

# — as root
loadkeys uk


## Two checks before touching the disk

# — as root
[ -d /sys/firmware/efi ] && echo UEFI || echo BIOS

lsblk


## Preparing the disk

# — as root
parted /dev/vda -- mklabel msdos
parted /dev/vda -- mkpart primary 1MB -2GB
parted /dev/vda -- mkpart primary linux-swap -2GB 100%

mkfs.ext4 -L nixos /dev/vda1
mkswap -L swap /dev/vda2
swapon /dev/vda2
mount /dev/disk/by-label/nixos /mnt


## Generating the initial configuration

# — as root
nixos-generate-config --root /mnt


## Describing the laboratory

# — as root
nano /mnt/etc/nixos/configuration.nix


## Installing

# — as root
nixos-install

poweroff


## First contact with the bench

nixos-version
readlink -f $(which bash)
ls /usr/bin

ip a | grep "inet 192"

ssh lab@192.168.122.206
