# F · The Forge Runner — the appendix's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the appendix, which teaches you to find your own.
# Disks, addresses and network names are those of our machine:
# find yours as the appendix teaches (lsblk, the DHCP lease)
# before copying.
# The "⚠ CAUTION" lines repeat the book's boxes: the command that
# follows can erase a disk or data. Reread the box first.

## One more machine, not one more privilege

# — prompt host$
cat /sys/module/kvm_amd/parameters/nested

# — prompt workshop$
git add machines/jury machines/workshop/configuration.nix flake.nix
sudo nixos-rebuild test --flake /etc/nixos
git commit -m "jury enters the repository — a machine for the runner"
sudo nixos-rebuild switch --flake /etc/nixos

mkdir -p /tmp/seed-jury/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@jury" \
    -f /tmp/seed-jury/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/seed-jury/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops secrets/jury.yaml

git add .sops.yaml secrets/jury.yaml
git commit -m "the round table welcomes jury — before its birth"

# ⚠ CAUTION (book): Only one address will receive disko
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#jury \
    --extra-files /tmp/seed-jury \
    root@192.168.122.98

ssh-keygen -lf /tmp/seed-jury/etc/ssh/ssh_host_ed25519_key.pub
ssh camille@jury

rm -r /tmp/seed-jury

# — prompt host$
virsh net-dhcp-leases default | grep jury

# — prompt camille@jury$
ls -l /dev/kvm


## The forge opens registration

# — prompt workshop$
git add modules/forge.nix
git commit -m "the forge resolves its actions at home — two mirrors and an address"
nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

sops secrets/jury.yaml

git add secrets/jury.yaml
git commit -m "the registration token enters jury's vault"


## Enrolling jury

# — prompt workshop$
git add modules/runner.nix machines/jury/configuration.nix
git commit -m "jury: the runner enrolls — the import is the decision"
nixos-rebuild switch --flake /etc/nixos#jury \
    --target-host camille@jury --sudo --ask-sudo-password

# — prompt camille@jury$
systemctl list-units 'gitea-runner*'

journalctl -u gitea-runner-jury -n 15


## The first verdict

# — prompt workshop$
git push

# — prompt camille@jury$
pgrep -a qemu | cut -c1-140


## The two courtrooms

# — prompt workshop$
nix eval nixpkgs#zola.version

cd ~/carnet
git add .forgejo/workflows/links.yaml
git commit -m "the notebook checks its links at every push"
git push

# — prompt camille@jury$
sudo podman images
