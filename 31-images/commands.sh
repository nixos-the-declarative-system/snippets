# 31 · Images and Containers — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The ISO: a rescue stick of your own

# — prompt workshop$
git add machines/rescue/

nix build .#nixosConfigurations.rescue.config.system.build.isoImage

nix eval .#nixosConfigurations.rescue.config.boot.supportedFilesystems

ls result/iso/

scp result/iso/nixos-minimal-*.iso you@192.168.122.1:

# — prompt host$
virt-install --name rescue-trial --memory 2048 --vcpus 2 \
    --cdrom nixos-minimal-*.iso --disk none --osinfo generic --boot uefi

virsh net-dhcp-leases default

# — prompt workshop$
ssh root@192.168.122.180

git commit -am "rescue: the fleet's ISO — the key replaces the emergency password"


## The pocket VM

# — prompt workshop$
nixos-rebuild build-vm --flake /etc/nixos#workshop

./result/bin/run-workshop-vm

nixos-rebuild build-vm --flake /etc/nixos#workshop
./result/bin/run-workshop-vm

journalctl -b | grep -i sops

echo "*.qcow2" >> .gitignore

git commit -am "workshop: the VM variant gets its draft settings"


## The machine image: the format is a parameter

# — prompt workshop$
nixos-rebuild build-image --flake /etc/nixos#showcase

nixos-rebuild build-image --image-variant qemu-efi --flake /etc/nixos#showcase

time nixos-rebuild build-image --image-variant qemu-efi --flake /etc/nixos#showcase
ls -lh result/

scp result/nixos-image-efi-qcow2-*.qcow2 \
    you@192.168.122.1:showcase-image-trial.qcow2

# — prompt host$
chmod +w showcase-image-trial.qcow2
virt-install --name showcase-image-trial --memory 2048 --vcpus 2 --import \
    --disk path=showcase-image-trial.qcow2 --osinfo generic --boot uefi

# — prompt workshop$
ssh camille@192.168.122.223
# — prompt showcase$
systemctl --failed

journalctl -b -u nginx
ls /run/secrets

# — prompt workshop$
git commit -am "showcase: the image has its portrait — disko steps aside for the variant"


## The container: a closure that travels

# — prompt workshop$
podman info

git commit -am "workshop: podman — containers with neither daemon nor privilege"
sudo nixos-rebuild switch --flake /etc/nixos#workshop

nix build .#tomate-image
podman load < result
podman run --rm tomate:1.2.0 25

nix build .#tomate-image && podman load < result
podman run --rm tomate:1.2.0 25

podman ps --format '{{.Names}}  {{.Status}}'
time podman stop compassionate_davinci

podman run --rm --init tomate:1.2.0 100

ls -lhL result
podman images

nix path-info -rsSh .#tomate

podman inspect tomate:1.2.0 \
    --format '{{range .RootFS.Layers}}{{println .}}{{end}}'

git commit -am "flake: tomate gets wrapped — an OCI image in the catalog"


## Other people's images

# — prompt workshop$
nix store prefetch-file https://github.com/nixos-the-declarative-system/\
sentinelle/releases/download/agent-3.0/sentinelle-agent-3.0.tar

git commit -am "showcase: the vendor's agent watches over the forge"

nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

# if this deployment is refused, "lacks a signature" (26.11 update, chapter 31):
sudo nix store sign --recursive --key-file /run/secrets/nix/signing-key $(nix build \
    --no-link --print-out-paths /etc/nixos#nixosConfigurations.showcase.config.system.build.toplevel)
nixos-rebuild switch --flake /etc/nixos#showcase \
    --target-host camille@showcase --sudo --ask-sudo-password

# — prompt showcase$
systemctl status podman-sentinelle

podman images
sudo podman images

journalctl -u podman-sentinelle -n 3

# — prompt workshop$
git commit -am "showcase: the name bridge — forge is the host"

# — prompt showcase$
journalctl -u podman-sentinelle -n 3

# — prompt workshop$
git commit -am "showcase: the agent's papers — the internal authority crosses the bridge"

# — prompt showcase$
journalctl -u podman-sentinelle -n 3


## The system container: a NixOS inside the NixOS

# — prompt workshop$
time sudo nixos-rebuild test --flake /etc/nixos#workshop

machinectl list
sudo nixos-container root-login trial
# — prompt [root@trial:~]#
readlink /run/current-system

systemctl status nginx | head -3
journalctl -u nginx -n 4

ip a
curl http://localhost/

# — prompt workshop$
sudo nixos-rebuild test --flake /etc/nixos#workshop
machinectl list
curl http://10.233.1.2/

sudo nixos-rebuild test --flake /etc/nixos#workshop
curl http://10.233.1.2/
sudo nixos-container run trial -- systemctl status nginx | head -3

sudo nixos-container destroy trial

ls /var/lib/nixos-containers/
sudo nixos-container destroy trial

nix shell nixpkgs#nixos-container
sudo nixos-container destroy trial
echo $?
sudo du -sh /var/lib/nixos-containers/

sudo rm -rf /var/lib/nixos-containers/trial
tree /var/lib/nixos-containers/

lsattr -d /var/lib/nixos-containers/trial/var/empty
sudo chattr -i /var/lib/nixos-containers/trial/var/empty
sudo rm -rf /var/lib/nixos-containers/trial
ls /var/lib/nixos-containers/
