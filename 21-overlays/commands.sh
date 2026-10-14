# 21 · Overlays and Overrides — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Tweaking the ingredients: override

nix repl nixpkgs
# — prompt nix-repl>
pkgs = legacyPackages.x86_64-linux
pkgs.git.version
pkgs.git.override.__functionArgs

# — prompt $
sudo nixos-rebuild test

ls /etc/profiles/per-user/camille/bin | grep credential
ls /run/current-system/sw/bin | grep credential


## Moving the version forward: the htop case

sudo nixos-rebuild test

sudo nixos-rebuild test

htop --version
rehash
htop --version

hash | grep htop


## The second fingerprint: the ripgrep case

sudo nixos-rebuild test

sudo nixos-rebuild test

sudo nixos-rebuild test
rg --version


## Shipping the fix: the tomate patch

tomate 100


## The problem with in-place tweaks

/run/current-system/sw/bin/htop --version


## The overlay: the tweak inserted into the pipeline

git add overlays/ configuration.nix
sudo nixos-rebuild test

htop --version
/run/current-system/sw/bin/htop --version

git commit -m "overlays: the tweaks enter the repository"

git add home.nix
sudo nixos-rebuild test
git commit -m "personal space: the parentheses move up into the layer"
sudo nixos-rebuild switch

readlink -f $(which tomate)

nix build .#tomate
nix log ./result

git commit -am "flake: the tomate output speaks the fleet's language"
