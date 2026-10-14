# 13 · Structuring Your Configuration — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Splitting without changing anything

readlink /run/current-system

sudo mkdir /etc/nixos/modules

sudo nixos-rebuild test
readlink /run/current-system


## The first custom option

sudo nixos-rebuild dry-activate

sudo nixos-rebuild test


## Under git, at last

sudo chown -R camille:users /etc/nixos
cd /etc/nixos

git config --global init.defaultBranch main
git init

git add -A
git commit -m "workshop: known state — installed, tested, structured"

git config --global user.name "Camille"
git config --global user.email "camille@example.org"
git commit -m "workshop: known state — installed, tested, structured"

sudo nixos-rebuild switch
