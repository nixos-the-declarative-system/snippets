# G · The Workstation on Real Hardware — the appendix's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the appendix, which teaches you to find your own.
# Disks, addresses and network names are those of our machine:
# find yours as the appendix teaches (lsblk, the DHCP lease)
# before copying.
# The "⚠ CAUTION" lines repeat the book's boxes: the command that
# follows can erase a disk or data. Reread the box first.

## What you take along: nothing, and everything that was never described

# — prompt old$
rsync -a --info=progress2 /home/ /run/media/camille/external/home-old/


## The stick in the drawer

# — prompt workshop$
nix build .#nixosConfigurations.rescue.config.system.build.isoImage

ls -l result/iso

# — prompt host$
virsh net-dhcp-leases default

scp camille@192.168.122.33:/etc/nixos/result/iso/nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso .

rm nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso

lsblk

# ⚠ CAUTION (book): dd writes wherever you point it
sudo dd if=nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso \
    of=/dev/sdi bs=4M status=progress conv=fsync


## The reconnaissance flight

# — prompt host$
sha256sum nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso
# — prompt workshop$
sha256sum result/iso/nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso

# — prompt host$
sudo cmp -n "$(stat -c %s nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso)" \
    nixos-minimal-26.05.20260722.b3fe958-x86_64-linux.iso /dev/sdi && echo "stick matches"

# — prompt [root@rescue:~]#
lsblk

ls /dev/tpm*
ip -4 a


## Networking on a laptop

# — prompt [root@rescue:~]#
nmcli radio wifi on
nmcli device wifi list

nmcli --ask device wifi connect "YourNetwork"
ip -4 a


## The seed, as a succession

# — prompt workshop$
mkdir -p /tmp/seed-workshop/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@workshop" \
    -f /tmp/seed-workshop/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/seed-workshop/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops updatekeys secrets/workshop.yaml

nano /tmp/luks-key


## One command

# ⚠ CAUTION (book): The target machine loses everything
# — prompt workshop$
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#workshop \
    --generate-hardware-config nixos-generate-config \
        ./machines/workshop/hardware-configuration.nix \
    --extra-files /tmp/seed-workshop \
    --disk-encryption-keys /tmp/luks-key /tmp/luks-key \
    root@192.168.8.10


## The first reboot

# — prompt workshop$
lsblk

sudo ls /run/secrets

systemctl --failed


## The observation comes home

# — prompt (sim)workshop$
git status --short

git diff machines/workshop/hardware-configuration.nix

git add machines/workshop machines/showcase flake.nix
git commit -m "workshop: the workstation changes bodies — fresh key, disk described, real observation"
git push

nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

rm -r /tmp/seed-workshop /tmp/luks-key

ssh camille@192.168.8.10 hostname


## The chip: the LUKS vault opens for its own machine

# — prompt workshop$
sudo cryptsetup luksDump /dev/sda3 | grep -A3 Tokens

sudo systemd-cryptenroll --tpm2-device=auto /dev/sda3

sudo cryptsetup luksDump /dev/sda3 | grep -A3 Tokens

sudo systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto \
    --tpm2-with-pin=yes /dev/sda3

sudo systemd-cryptenroll --wipe-slot=tpm2 /dev/sda3


## The headless machine

# — prompt workshop$
sudo mkdir -p /etc/secrets/initrd
sudo ssh-keygen -t ed25519 -N "" \
    -f /etc/secrets/initrd/ssh_host_ed25519_key

ls -l /sys/class/net/*/device/driver

# — prompt (sim)workshop$
nixos-rebuild switch --flake /etc/nixos#workshop \
    --target-host camille@192.168.8.10 --sudo --ask-sudo-password
# — prompt workshop$
sudo reboot

# — prompt host$
ssh -p 2222 root@192.168.8.10
# — prompt -bash-5.3#
systemd-tty-ask-password-agent


## Your keys

# — prompt workshop$
nix shell nixpkgs#sbctl
sudo sbctl create-keys
tree /var/lib/sbctl


## The proof, the commit, the switch

# — prompt (sim)workshop$
nixos-rebuild build --flake /etc/nixos#workshop

git add flake.nix flake.lock machines/workshop/configuration.nix
git commit -m "workshop: the signed chain — lanzaboote in the flake, the firmware checks our keys"
git push

nixos-rebuild switch --flake /etc/nixos#workshop \
    --target-host camille@192.168.8.10 --sudo --ask-sudo-password

# — prompt workshop$
sudo sbctl verify


## Enrollment

# — prompt workshop$
bootctl status

sudo sbctl enroll-keys --microsoft

sudo reboot
bootctl status


## The handover

# — prompt (sim)workshop$
ssh -t camille@192.168.8.10 "sudo chown -R camille /etc/nixos"
rsync -a /etc/nixos/ camille@192.168.8.10:/etc/nixos/

nix flake archive --to ssh-ng://camille@192.168.8.10 /etc/nixos

rsync -a ~/.ssh/ camille@192.168.8.10:.ssh/

# — prompt workshop$
mkdir -p ~/.config/sops/age
cp /run/media/camille/roots/keys.txt ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
udisksctl unmount -b /dev/disk/by-label/roots
udisksctl lock -b /dev/disk/by-partlabel/roots

# — prompt (sim)workshop$
ssh -t camille@showcase sudo systemctl start restic-backups-daily
ssh -t camille@showcase sudo poweroff


## The ground declares itself

# — prompt workshop$
sudo nixos-rebuild switch --flake /etc/nixos#workshop

virsh uri
virsh list --all
ls -l /dev/kvm


## The showcase moves in, and its forge with it

# — prompt workshop$
nix build .#nixosConfigurations.rescue.config.system.build.isoImage

sudo virsh net-edit default

virsh net-dhcp-leases default

mkdir -p /tmp/seed-showcase/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@showcase" \
    -f /tmp/seed-showcase/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age nixpkgs#sops
ssh-to-age < /tmp/seed-showcase/etc/ssh/ssh_host_ed25519_key.pub
vi /etc/nixos/.sops.yaml

sops updatekeys secrets/showcase.yaml
git add .sops.yaml secrets/showcase.yaml
git commit -m "the showcase moves under a new roof — fresh key at the round table"

nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#showcase \
    --extra-files /tmp/seed-showcase \
    root@192.168.122.97

ssh camille@showcase
ssh-keygen -R showcase
ssh-keygen -R forge
ssh camille@showcase

curl http://showcase
ssh camille@showcase "psql -c '\dt'"

# — prompt camille@showcase$
sudo systemctl stop forgejo
sudo restic-daily restore latest --target /

sudo chown -R forgejo:forgejo /var/lib/forgejo

sudo -u postgres dropdb forgejo
sudo -u postgres createdb -O forgejo forgejo
sudo zcat /var/backup/postgresql/forgejo.sql.gz | sudo -u postgres psql forgejo
sudo zcat /var/backup/postgresql/camille.sql.gz | sudo -u postgres psql camille

sudo systemctl start forgejo
systemctl status forgejo


## The whole fleet, under its own roof

# — prompt workshop$
git add machines/showcase/configuration.nix
git commit -m "the fleet moves in — the showcase reborn under its new roof, the .1 host has a name"

git push


## The test drive

# — prompt workshop$
nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

git clone forgejo@forge:camille/carnet.git ~/carnet
