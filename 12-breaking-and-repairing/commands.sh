# 12 · Breaking and Repairing — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
# The "⚠ CAUTION" lines repeat the book's boxes: the command that
# follows can erase a disk or data. Reread the box first.

## Net zero: the refused error

sudo nixos-rebuild switch


## Trying without engaging: test

sudo nixos-rebuild dry-activate

sudo nixos-rebuild test

readlink /run/current-system
readlink /nix/var/nix/profiles/system
nixos-rebuild list-generations


## Engaging, and taking it back: the rollback

sudo nixos-rebuild switch

sudo nixos-rebuild switch --rollback
systemctl status sshd

nixos-rebuild list-generations

sudo nixos-rebuild switch
nixos-rebuild list-generations

sudo nix-env --profile /nix/var/nix/profiles/system --switch-generation 2
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch


## Breaking the boot, without fear

# ⚠ CAUTION (book): Never break the boot remotely
sudo nixos-rebuild boot
sudo reboot

sudo nixos-rebuild switch

nixos-rebuild list-generations

readlink /nix/var/nix/profiles/system-2-link /nix/var/nix/profiles/system-4-link /nix/var/nix/profiles/system-6-link
