# 26 · Provisioning from Scratch: disko and nixos-anywhere — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The body, before the description

# — as root
lsblk

nixos-generate-config --show-hardware-config


## The disk's recipe: disko

# — prompt workshop$
nix flake lock


## The trial machine

# — prompt workshop$
git add machines/trial flake.nix flake.lock
git commit -m "the trial enters the repository — disk included"


## The identity seed

# — prompt workshop$
mkdir -p /tmp/seed-trial/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@trial" \
    -f /tmp/seed-trial/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/seed-trial/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#mkpasswd
mkpasswd -m sha-512

nix shell nixpkgs#sops
sops secrets/trial.yaml

git add .sops.yaml secrets/trial.yaml
git commit -m "the round table welcomes the trial — before its birth"


## A single command

# — prompt workshop$
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#trial \
    --extra-files /tmp/seed-trial \
    root@192.168.122.41

ssh camille@192.168.122.41
# — prompt camille@trial$
sudo -v        # the vault's password, decrypted thanks to the seed
exit
# — prompt workshop$
ssh camille@192.168.122.41 nixos-rebuild list-generations


## The server at the end of the world

# — prompt host$
virsh net-update default add ip-dhcp-host \
    "<host mac='52:54:00:…' name='granite' ip='192.168.122.62'/>" \
    --live --config

virsh snapshot-create-as granite delivery

# — prompt workshop$
mkdir -p /tmp/seed-granite/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@granite" \
    -f /tmp/seed-granite/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/seed-granite/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#mkpasswd
mkpasswd -m sha-512

nix shell nixpkgs#sops
sops secrets/granite.yaml

nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#granite \
    --generate-hardware-config nixos-generate-config \
        ./machines/granite/hardware-configuration.nix \
    --extra-files /tmp/seed-granite \
    root@192.168.122.62

git status --short machines/granite/

git add machines/granite/hardware-configuration.nix
git commit -m "granite is born — the complete folder, the observation dictated by the machine"

ssh camille@192.168.122.62 nixos-rebuild list-generations
