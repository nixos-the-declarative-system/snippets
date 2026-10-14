# 15 · Users and Packages — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The account, revisited and completed

sudo nixos-rebuild test


## The two declarative levels

git add -A && git commit -m "users: zsh and personal tooling"
sudo nixos-rebuild switch

readlink -f $(which rg)
ls /etc/profiles/per-user/camille/bin


## The first login

cat ~/.zshrc


## The throwaway tool: nix-shell -p

nix-shell -p cowsay
# — prompt [nix-shell:~]$
cowsay "trial without engaging"
exit
# — prompt $
cowsay hop


## The imperative dead end: nix-env

nix-env -iA nixos.hello
hello

readlink -f $(which hello)
readlink ~/.nix-profile

nix-env -e hello


## Where to declare what

echo $PATH
