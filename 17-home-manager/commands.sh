# 17 · Home Manager — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
ls -A ~


## Hooking it up

sudo nix-channel --add \
    https://github.com/nix-community/home-manager/archive/release-26.11.tar.gz \
    home-manager
sudo nix-channel --update
sudo nix-channel --list

sudo nixos-rebuild switch
nixos-version

git add -A && git commit -m "personal space: the Home Manager hookup"
sudo nixos-rebuild switch


## The tooling moves into home.nix

ls /etc/profiles/per-user/camille/bin

git add -A && git commit -m "personal space: the tooling moves into home.nix"
sudo nixos-rebuild switch


## The first dotfile: your git identity

ls -l ~/.gitconfig
ls -l ~/.config/git/config

git config --show-origin --get user.name
git config --show-origin --get alias.st

git config --show-origin --get user.name

git config --global core.editor vim

git add -A && git commit -m "personal space: git identity declared"
sudo nixos-rebuild switch


## The shell, on both sides

cat ~/.zshrc

ls -l ~/.zshrc

git add -A && git commit -m "personal space: zsh set up"
sudo nixos-rebuild switch


## The desktop settings, at last

dconf watch /

git add -A && git commit -m "personal space: the desktop settings enter the repository"
sudo nixos-rebuild switch
