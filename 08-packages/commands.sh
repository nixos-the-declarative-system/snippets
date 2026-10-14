# 08 · Where Packages Come From: Derivations and nixpkgs — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## A package under the microscope

nix repl
# — prompt nix-repl>
:l <nixpkgs>

htop
bashInteractive

# — prompt $
nix-store --query --outputs /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv
readlink -f $(which bash)


## The derivation: the frozen plan

nix derivation show /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv

nix --extra-experimental-features nix-command \
    derivation show /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv


## The sandboxed build: the clean room

nix-store --query --requisites /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv | wc -l


## Build or download: substitution

nix-build '<nixpkgs>' -A hello
./result/bin/hello

nix-build '<nixpkgs>' -A hello --check


## nixpkgs: the library of recipes

nix repl
# — prompt nix-repl>
:l <nixpkgs>
hello.meta.position
