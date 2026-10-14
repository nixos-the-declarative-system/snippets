# B · Debugging — the appendix's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the appendix, which teaches you to find your own.

## Reading a trace: the method

sudo nixos-rebuild switch --flake /etc/nixos#workshop --show-trace

# — prompt nix-repl>
builtins.trace "passing through here" (1 + 1)


## The build fails

nix log .#tomate

nix build .#tomate --keep-failed
sudo ls /nix/var/nix/builds/nix-2182-1298298367/build/


## Activation succeeds, and yet

nix store diff-closures /run/current-system ./result


## Querying the store

nix why-depends /run/current-system /nix/store/…-openssl-3.6.3

cd ~/src/pilotage
readlink -f $(which python3)
nix-store --query --roots /nix/store/7b0n6fy83fn9nhna3gvh56j7zg7pb0hn-python3-3.12.14-env

cd ~
nix-store --query --roots /nix/store/7b0n6fy83fn9nhna3gvh56j7zg7pb0hn-python3-3.12.14-env

nix store diff-closures /nix/var/nix/profiles/system-49-link /nix/var/nix/profiles/system-50-link
