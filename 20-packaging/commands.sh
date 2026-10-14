# 20 · Packaging: Your First Derivation — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Plugging into the flake

git add packages/ flake.nix
nix build .#tomate

nix build .#tomate
./result/bin/tomate 25

echo "result" >> .gitignore
git add .gitignore packages/tomate.nix
git commit -m "packages: tomate, first homemade recipe"


## Integrating it into the workstation

readlink -f $(which tomate)

git add home.nix
git commit -m "personal space: tomate joins the tooling"
sudo nixos-rebuild switch


## Quick cooking: your own scripts

mkdir -p ~/Projects/trial ~/Backups && echo hello > ~/Projects/trial/note.txt

backup-projects
ls ~/Backups/projects/trial/

git restore home.nix
sudo nixos-rebuild test
command -v backup-projects
rm -r ~/Projects/trial ~/Backups


## A package that is not a program

cd /etc/nixos
git clone https://github.com/nixos-the-declarative-system/carnet site
rm -rf site/.git
git add site/
git commit -m "site: the notebook adopted (cloned, relieved of its history)"

git add packages/ flake.nix
nix build .#my-blog
nix shell nixpkgs#python3 --command python3 -m http.server --directory ./result 8000

git commit -m "packages: my-blog, the site as a recipe"
