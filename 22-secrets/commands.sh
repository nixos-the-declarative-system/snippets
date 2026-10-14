# 22 · Secrets — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The public square

ls -l $(readlink -f /etc/demo.conf)
grep -ri "password" /nix/store/*-etc-demo.conf

ls -l $(readlink -f /etc/demo.conf)
grep -ri "password" /nix/store/*-etc-demo.conf


## The hookup: sops, age and sops-nix

nix flake lock
sudo nixos-rebuild test
git add flake.nix flake.lock
git commit -m "secrets: sops-nix hooked up to the flake"
sudo nixos-rebuild switch


## The identities

nix shell nixpkgs#ssh-to-age
ssh-to-age < /etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#age
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt


## The first secret

nix shell nixpkgs#mkpasswd
mkpasswd -m sha-512

nix shell nixpkgs#sops
mkdir secrets && sops secrets/workshop.yaml

git add secrets/ .sops.yaml


## The wiring

sudo nixos-rebuild test

sudo ls -l /run/secrets-for-users/camille/
mount | grep /run/secrets

git add configuration.nix modules/users.nix
git commit -m "secrets: camille's password, encrypted in the repository"
sudo nixos-rebuild switch
