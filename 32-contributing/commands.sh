# 32 · Contributing to nixpkgs — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The pull request: tomate moves upstream

# — prompt workshop$
nix build .#tomate

nix build .#tomate
./result/bin/tomate 100

sudo nixos-rebuild test --flake /etc/nixos
git add -A && git commit -m "tomate 1.2.1: the recipe follows léa, the overlay starts emptying"
sudo nixos-rebuild switch --flake /etc/nixos

cd ~/src
git clone --filter=blob:none git@github.com:camille/nixpkgs.git
cd nixpkgs && git switch -c tomate-init
mkdir -p pkgs/by-name/to/tomate
cp /etc/nixos/packages/tomate.nix pkgs/by-name/to/tomate/package.nix

nix build .#tomate

nix eval .#tomat.meta.description --raw

git add pkgs/by-name/to/tomate
nix build .#tomate
./result/bin/tomate 25
