# 14 · Services — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## Reading a module before enabling it

nixos-option services.openssh

nixos-option services.openssh.openFirewall

nixos-option networking.firewall.allowedTCPPorts


## Hardening access

ssh-keygen -t ed25519

git add -A && git commit -m "remote access: key only, root excluded"
sudo nixos-rebuild switch


## The first visible service: nginx

sudo mkdir -p /srv/www
echo '<h1>workshop — local page</h1>' | sudo tee /srv/www/index.html
sudo nixos-rebuild test
curl http://localhost

git add -A && git commit -m "web: nginx serves /srv/www on localhost"
sudo nixos-rebuild switch

nixos-option networking.firewall.allowedTCPPorts

git add -A && git commit -m "web: port 80 open on the local network"
sudo nixos-rebuild switch

nixos-option networking.firewall.allowedTCPPorts


## Anatomy: from module to unit

systemctl cat nginx.service

readlink -f /etc/systemd/system/nginx.service


## State takes the stage: postgresql

sudo -u postgres psql -c 'SELECT version();'
psql -c '\conninfo'

git add -A && git commit -m "database: PostgreSQL, camille database"
sudo nixos-rebuild switch

sudo ls /var/lib/postgresql


## The workstation at the end of the day

git log --oneline
