# 19 · Flakes: The Migration — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The status, and the decision

git add configuration.nix
git commit -m "nix: enable flakes and nix-command"
sudo nixos-rebuild switch


## The migration, step by step

cd /etc/nixos
nix flake lock

git add flake.nix
nix flake lock

curl -s https://api.github.com/repos/NixOS/nixpkgs/commits/b3fe9581c906 \
    | jq -r .sha

sudo nixos-rebuild test --flake /etc/nixos#workshop

git add flake.nix flake.lock modules/users.nix
git commit -m "flakes: the inputs join the repository"
sudo nixos-rebuild switch --flake /etc/nixos#workshop

nixos-version
sudo nixos-rebuild list-generations


## The generation that knows where it comes from

sudo nixos-rebuild list-generations

sudo nixos-rebuild test
nixos-version --configuration-revision

git add flake.nix
git commit -m "flake: every generation carries its commit"
sudo nixos-rebuild switch

nixos-version --configuration-revision
git log -1 --oneline
sudo nixos-rebuild list-generations


## Everyday commands, translated

nix flake update
git diff flake.lock

git restore flake.nix flake.lock

nix registry list

sudo nix-channel --remove nixos
sudo nix-channel --remove home-manager
