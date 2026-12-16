# 25 · Deploying Remotely — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Trust is declared

# — prompt workshop$
nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

(umask 077; nix key generate-secret --key-name workshop-1 > /tmp/workshop-1.secret)
nix key convert-secret-to-public < /tmp/workshop-1.secret

nix shell nixpkgs#sops
sops secrets/workshop.yaml

sops -d --extract '["nix"]["signing-key"]' secrets/workshop.yaml \
    | nix key convert-secret-to-public

rm /tmp/workshop-1.secret

# — prompt camille@showcase$
nix config show trusted-public-keys


## The move

# — prompt workshop$
nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

ssh camille@showcase nixos-rebuild list-generations
ssh camille@showcase systemctl list-timers nix-gc.timer


## The repository leaves the showcase

# — prompt workshop$
ssh -t camille@showcase sudo rm -r /etc/nixos /etc/nixos.first-day


## The other way around: `--build-host`

# — prompt workshop$
nixos-rebuild switch --flake /etc/nixos#showcase \
    --build-host camille@showcase --target-host camille@showcase \
    --sudo --ask-sudo-password
