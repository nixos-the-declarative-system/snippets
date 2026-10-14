# 30 · Testing Your Configuration — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## A disposable machine inside a derivation

# — prompt workshop$
git add tests/

nix build -L .#checks.x86_64-linux.web

nix build -L .#checks.x86_64-linux.web

git commit -am "tests: web.nix under scrutiny — the module provides nginx and expects its page"


## Several machines in the same test

# — prompt workshop$
git add tests/
nix build -L .#checks.x86_64-linux.web-network-access


## Stepping inside the test machine

# — prompt workshop$
nix build .#checks.x86_64-linux.web-network-access.driverInteractive
./result/bin/nixos-test-driver

# — prompt $
iptables -L nixos-fw -n
iptables -L nixos-fw-refuse -n

# — prompt workshop$
echo ".nixos-test-history" >> .gitignore


## nix flake check: the final exam

# — prompt workshop$
nix flake check

git commit -am "tests: the final exam — two trial machines and a toplevel in checks"
