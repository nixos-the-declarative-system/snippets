# 24 · The Private Forge — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The house's authority

# — prompt workshop$
cd /etc/nixos
nix shell nixpkgs#minica --command minica -domains forge

mkdir certificates
cp minica.pem     certificates/authority.pem   # the authority — the fleet's trust
cp forge/cert.pem certificates/forge.pem       # the certificate — served by nginx
mkdir -p ~/.config/minica
mv minica.pem minica-key.pem ~/.config/minica/

cat forge/key.pem                        # the content to copy
nix shell nixpkgs#sops nixpkgs#openssl   # vaults and certificates, one session
sops secrets/showcase.yaml

ls certificates/
openssl x509 -in certificates/forge.pem -noout -subject -dates
openssl verify -CAfile certificates/authority.pem certificates/forge.pem
sops -d --extract '["forge"]["tls-key"]' secrets/showcase.yaml \
    | openssl pkey -check -noout

rm -rf forge/


## A declared forge

# — prompt showcase$
sudo nixos-rebuild test --flake /etc/nixos

journalctl -u nginx -n 10

# — prompt workshop$
curl -I http://showcase

curl https://forge

curl -I https://forge


## The inhabited forge

# — prompt showcase$
sudo -u forgejo env FORGEJO_WORK_DIR=/var/lib/forgejo \
    forgejo admin user create --admin --username camille \
    --email camille@forge --random-password

# — prompt workshop$
git remote add origin forgejo@forge:camille/nixos.git
git push -u origin main

# — prompt showcase$
git remote set-url origin forgejo@forge:camille/nixos.git
git pull


## Access for the machines

# — prompt workshop$
sudo nix flake metadata --refresh git+https://forge/camille/nixos

cd /etc/nixos
git clone forgejo@forge:camille/carnet.git ~/carnet
cp -r site/* ~/carnet/
cd ~/carnet && git add -A && git commit -m "the notebook moves in: a repository of its own" && git push

cd /etc/nixos
git rm -r site/

sudo nix build /etc/nixos#my-blog        # succeeds
# — prompt showcase$
sudo nix build /etc/nixos#my-blog

# — prompt workshop$
nix flake lock
git diff flake.lock


## The showcase serves the notebook

# — prompt workshop$
curl http://showcase
