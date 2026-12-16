# 27 · Rebuilding from Scratch — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
# The "⚠ CAUTION" lines repeat the book's boxes: the command that
# follows can erase a disk or data. Reread the box first.

## The dividing line

# — prompt camille@showcase$
sudo ls /var/lib/forgejo

# — prompt host$
virt-viewer workshop & disown

# — prompt workshop$
lsblk

# ⚠ CAUTION (book): The target stick loses everything
udisksctl unmount -b /dev/sda1
nix shell nixpkgs#parted
sudo parted /dev/sda -- mklabel gpt
sudo parted /dev/sda -- mkpart roots 1MB 100%

sudo cryptsetup luksFormat /dev/disk/by-partlabel/roots
sudo cryptsetup open /dev/disk/by-partlabel/roots roots
sudo mkfs.ext4 -L roots -E root_owner=$(id -u):$(id -g) /dev/mapper/roots
sudo cryptsetup close roots

cp ~/.config/sops/age/keys.txt /run/media/camille/roots/
udisksctl unmount -b /dev/disk/by-label/roots
udisksctl lock -b /dev/disk/by-partlabel/roots


## Resurrecting granite

# — prompt host$
virsh snapshot-revert granite delivery

# — prompt workshop$
mkdir -p /tmp/seed-granite/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@granite" \
    -f /tmp/seed-granite/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/seed-granite/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops updatekeys secrets/granite.yaml

git add .sops.yaml secrets/granite.yaml machines/workshop
git commit -m "granite raised — fresh key at the round table, folder intact"
sudo nixos-rebuild switch --flake /etc/nixos

nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#granite \
    --extra-files /tmp/seed-granite \
    root@192.168.122.62

ssh camille@granite nixos-rebuild list-generations


## The backup is described

# — prompt workshop$
ssh-keygen -t ed25519 -N "" -C "backup@showcase" \
    -f /tmp/backup-key

sops secrets/showcase.yaml

ssh-keyscan -t ed25519 granite

nixos-rebuild switch --flake /etc/nixos#granite \
    --target-host camille@granite --sudo --ask-sudo-password
nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

ssh -t camille@showcase sudo systemctl start \
    postgresqlBackup-camille postgresqlBackup-forgejo
ssh -t camille@showcase sudo systemctl start restic-backups-daily
ssh -t camille@showcase sudo restic-daily snapshots


## The exercise: the death of the showcase

# — prompt workshop$
git rm machines/showcase/hardware-configuration.nix
git add machines/showcase flake.nix
git commit -m "the showcase's succession — the disk described, the observation thanked"

mkdir -p /tmp/seed-showcase/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@showcase" \
    -f /tmp/seed-showcase/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/seed-showcase/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops updatekeys secrets/showcase.yaml
git add .sops.yaml secrets/showcase.yaml
git commit -m "the next showcase's identity — the old key leaves the round table"

git push
ssh -t camille@showcase sudo systemctl start \
    postgresqlBackup-camille postgresqlBackup-forgejo
ssh -t camille@showcase sudo systemctl start restic-backups-daily
ssh -t camille@showcase sudo restic-daily snapshots


## The rebirth

# — prompt host$
virsh net-update default add ip-dhcp-host \
    "<host mac='52:54:00:…' name='showcase' ip='192.168.122.97'/>" \
    --live --config

# if the dead machine still holds its lease (errata, E15):
virsh net-dhcp-leases default
sudo dhcp_release virbr0 192.168.122.97 52:54:00:…

# — prompt workshop$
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
sudo -u postgres dropdb forgejo
sudo -u postgres createdb -O forgejo forgejo
sudo zcat /var/backup/postgresql/forgejo.sql.gz | sudo -u postgres psql forgejo
sudo zcat /var/backup/postgresql/camille.sql.gz | sudo -u postgres psql camille

sudo systemctl start forgejo
journalctl -u forgejo

sudo ls -ln /var/lib/forgejo
id forgejo

sudo chown -R forgejo:forgejo /var/lib/forgejo
sudo systemctl reset-failed forgejo
sudo systemctl start forgejo


## The human's state

# — prompt workshop$
sops secrets/workshop.yaml

cp -r ~/.config/minica /run/media/camille/roots/
diff -r ~/.config/minica /run/media/camille/roots/minica
rm -r ~/.config/minica
udisksctl unmount -b /dev/disk/by-label/roots
udisksctl lock -b /dev/disk/by-partlabel/roots

nixos-rebuild switch --flake /etc/nixos#granite \
    --target-host camille@granite --sudo --ask-sudo-password
sudo nixos-rebuild switch --flake /etc/nixos
sudo systemctl start restic-backups-daily
sudo restic-daily snapshots
