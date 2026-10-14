# 05 · The Store: The Anatomy — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Following the trail: where bash really lives

which bash
readlink -f $(which bash)

ls $(dirname $(readlink -f $(which bash)))/..
ls /nix/store/0641h8qfqaxnwrsw2nzrz6i1wbzyx92l-bash-interactive-5.3p9/bin

ls /nix/store | wc -l
ls /nix/store | head -4


## A read-only warehouse

touch /nix/store/0641h8qfqaxnwrsw2nzrz6i1wbzyx92l-bash-interactive-5.3p9/bin/bashbug
sudo touch /nix/store/0641h8qfqaxnwrsw2nzrz6i1wbzyx92l-bash-interactive-5.3p9/bin/bashbug

mount | grep /nix/store


## Where the FHS fades away

ldd $(readlink -f $(which bash))

readlink -f /etc/os-release
ls -l /etc/ssh/ssh_config /etc/fstab
readlink -f /etc/static/fstab /etc/static/ssh/ssh_config
