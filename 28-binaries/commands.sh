# 28 · Binaries from Elsewhere — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.
# — prompt workshop$
curl -LO https://github.com/nixos-the-declarative-system/sentinelle/\
releases/download/v2.8.0/sentinelle-linux-x86_64.tar.gz
tar xf sentinelle-linux-x86_64.tar.gz
cd sentinelle-2.8.0
./sentinelle --version


## A refusal spelled out

# — prompt workshop$
nix shell nixpkgs#file nixpkgs#patchelf
file ./sentinelle

ls -l /lib64/ld-linux-x86-64.so.2

patchelf --print-interpreter ./sentinelle
patchelf --print-needed ./sentinelle

patchelf --print-interpreter "$(readlink -f /run/current-system/sw/bin/ls)"

"$(patchelf --print-interpreter "$(readlink -f /run/current-system/sw/bin/ls)")" --version


## patchelf: repairing a binary by hand

# — prompt workshop$
patchelf --set-interpreter \
    "$(patchelf --print-interpreter "$(readlink -f /run/current-system/sw/bin/ls)")" \
    ./sentinelle
./sentinelle --version

nix build nixpkgs#openssl.out --out-link openssl
patchelf --set-rpath "$(realpath openssl)/lib" ./sentinelle
./sentinelle --version


## Making it a citizen: autoPatchelfHook

# — prompt workshop$
nix store prefetch-file https://github.com/nixos-the-declarative-system/\
sentinelle/releases/download/v2.8.0/sentinelle-linux-x86_64.tar.gz

cd /etc/nixos
git add packages/sentinelle.nix
sudo nixos-rebuild test --flake /etc/nixos

sentinelle --version
readlink -f "$(command -v sentinelle)"

git commit -am "packages: sentinelle, the extra becomes a citizen"
sudo nixos-rebuild switch --flake /etc/nixos


## Binaries that arrive on their own: nix-ld

# — prompt workshop$
ls -l /lib64/ld-linux-x86-64.so.2

./sentinelle --version

cd /etc/nixos
git commit -am "workshop: nix-ld, the rendezvous kept by a doorman"
sudo nixos-rebuild switch --flake /etc/nixos

cd ~/trial/sentinelle-2.8.0
env -i ./sentinelle --version


## buildFHSEnv : the whole world, rented

# — prompt workshop$
git add packages/fhs.nix
sudo nixos-rebuild test --flake /etc/nixos

cd ~
fhs
# — prompt [fhs]$
ls /usr/bin | head -3
ls -l /lib64/ld-linux-x86-64.so.2
cd ~/trial/sentinelle-2.8.0
./sentinelle --version
exit
# — prompt workshop$
ls /usr/bin

cd /etc/nixos
git commit -am "packages: fhs, a pocket-sized conventional Linux"
sudo nixos-rebuild switch --flake /etc/nixos
