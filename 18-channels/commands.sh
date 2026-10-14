# 18 · Channels and Their Limits — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
sudo nix-channel --update
sudo nixos-rebuild switch


## The channel, taken apart

sudo nix-channel --list


## The two-machine experiment

nixos-version
sudo nixos-rebuild list-generations
