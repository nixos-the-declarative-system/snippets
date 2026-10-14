# D · Troubleshooting — the appendix's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the appendix, which teaches you to find your own.

## "The disk is full"

nixos-rebuild list-generations
sudo nix-collect-garbage --delete-older-than 30d

nix-store --gc --print-roots | grep -v -e censored -e ^/proc


## "A generation does not boot"

# — as root
/nix/var/nix/profiles/system-47-link/bin/switch-to-configuration boot


## "Avahi no longer restarts"

journalctl -u avahi-daemon -b | grep -E "died|File exists|Failed"
