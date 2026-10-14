# 06 · Closures, Profiles and Generations — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The closure: dependencies taken seriously

nix-store --query --references $(readlink -f $(which bash))

nix-store --query --requisites $(readlink -f $(which bash))
nix-store --query --requisites $(readlink -f $(which bash)) | wc -l

nix-store --query --referrers /nix/store/im7mcigg1x2bq9rg7z3h3i26pjmss0c7-readline-8.3p3


## Profiles: stable names for moving paths

which bash
readlink /run/current-system
readlink -f /run/current-system/sw

nix-store --query --requisites /run/current-system | wc -l

ls -l /nix/var/nix/profiles/


## Generations: a bootable history

sudo nano /etc/nixos/configuration.nix

sudo nixos-rebuild switch

ls -l /nix/var/nix/profiles/
nixos-rebuild list-generations

sudo nixos-rebuild switch --rollback
htop
ls -l /nix/var/nix/profiles/ | grep 'system ->'


## The garbage collector and its roots

sudo nix-store --gc --print-roots | grep -v /proc

sudo nix-collect-garbage --delete-older-than 7d
