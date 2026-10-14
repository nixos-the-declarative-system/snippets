# 09 · The Module System — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Exploring the options

nixos-option services.openssh.enable


## The merge at work

sudo nano /etc/nixos/lab.nix

sudo nixos-rebuild switch


## Conflicts and priorities

sudo nixos-rebuild switch

sudo nixos-rebuild switch

nixos-option time.timeZone
