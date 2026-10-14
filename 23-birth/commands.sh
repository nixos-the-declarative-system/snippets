# 23 · Birth of the Server: Several Machines, a Single Repository — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
# The "⚠ CAUTION" lines repeat the book's boxes: the command that
# follows can erase a disk or data. Reread the box first.

## Making room: one folder per machine

cd /etc/nixos
mkdir -p machines/workshop machines/showcase
git mv configuration.nix hardware-configuration.nix machines/workshop/

sudo nixos-rebuild test --flake /etc/nixos
readlink /run/current-system
nix store diff-closures /nix/var/nix/profiles/system /run/current-system


## The promised switches

sudo nixos-rebuild test --flake /etc/nixos
nixos-option --flake /etc/nixos#workshop networking.firewall.allowedTCPPorts
curl http://localhost


## The body: the minimal machine

# — prompt host$
virt-install \
    --name showcase \
    --memory 4096 --vcpus 4 \
    --disk size=40,format=qcow2,bus=virtio \
    --cdrom latest-nixos-minimal-x86_64-linux.iso \
    --boot uefi \
    --osinfo generic

# ⚠ CAUTION (book): Everything that follows erases the target disk
# — as root
parted /dev/vda -- mklabel gpt
parted /dev/vda -- mkpart ESP fat32 1MB 1GB
parted /dev/vda -- set 1 esp on
parted /dev/vda -- mkpart root ext4 1GB -4GB
parted /dev/vda -- mkpart swap linux-swap -4GB 100%

mkfs.fat -F 32 -n BOOT /dev/disk/by-partlabel/ESP
mkfs.ext4 -L nixos /dev/disk/by-partlabel/root
mount /dev/disk/by-label/nixos /mnt
mkdir -p /mnt/boot
mount -o umask=077 /dev/disk/by-label/BOOT /mnt/boot
nixos-generate-config --root /mnt

nixos-install
nixos-enter --root /mnt -c 'passwd camille'
poweroff

# — prompt showcase$
ip -4 addr show ens3


## The round table widens

# — prompt workshop$
nix shell nixpkgs#ssh-to-age
ssh-keyscan -t ed25519 showcase 2>/dev/null | ssh-to-age

nix shell nixpkgs#sops
sops secrets/showcase.yaml


## The adoption

# — prompt workshop$
scp camille@showcase:/etc/nixos/hardware-configuration.nix machines/showcase/
git add machines/showcase/ && git commit -m "showcase: the hardware observation"

# — prompt showcase$
ssh-keygen -t ed25519
cat ~/.ssh/id_ed25519.pub

nix-shell -p git --run "git clone camille@192.168.122.33:/etc/nixos nixos"
sudo mv /etc/nixos /etc/nixos.first-day
sudo mv nixos /etc/nixos

sudo nixos-rebuild switch --flake /etc/nixos#showcase \
    --option experimental-features "nix-command flakes"


## The showcase at work

# — prompt workshop$
ssh camille@showcase

curl http://showcase

# — prompt camille@showcase$
sudo mkdir -p /srv/www
echo '<h1>showcase — the fleet'"'"'s first service</h1>' | sudo tee /srv/www/index.html

# — prompt workshop$
curl http://showcase

psql -h showcase -U camille
# — prompt camille=>
\conninfo
