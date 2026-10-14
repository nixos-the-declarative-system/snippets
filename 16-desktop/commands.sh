# 16 · The Desktop — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The laboratory, back in service

virsh snapshot-create-as nixos-lab before-desktops

sudo nixos-rebuild test

gnome-session-quit --logout

ls ~/.config

virsh snapshot-revert nixos-lab before-desktops

ls ~/.config


## The desktop in five lines

sudo nixos-rebuild test

git add -A && git commit -m "desktop: GNOME on the workstation"
sudo nixos-rebuild switch
sudo reboot

git add -A && git commit -m "desktop: the hypervisor's clipboard"
sudo nixos-rebuild switch


## Sound: one line, thirty years of history

nix-shell -p pulseaudio --run "pactl info"

nixos-option services.pipewire.enable


## The printer that introduces itself

git add -A && git commit -m "desktop: printing and network discovery"
sudo nixos-rebuild switch
