# 29 · Development Environments — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The flake leaves /etc/nixos

# — prompt workshop$
git clone https://github.com/nixos-the-declarative-system/tomate ~/src/tomate
cd ~/src/tomate
git switch -c phantom-dot v1.2.0

git add flake.nix
nix develop
gcc --version
which gcc
make && ./tomate 25
exit
gcc --version

git add flake.nix flake.lock
git commit -m "Development environment: gcc, make, gdb"

nix develop
./tomate 100

make && ./tomate 100

git commit -am "Timer: no more phantom dot when dropping below 100 minutes"
exit


## The recipe and the workbench: a single truth

# — prompt workshop$
git add tomate.nix flake.nix
nix flake show

nix build
./result/bin/tomate 100

echo "result" >> .gitignore
git add .gitignore
git commit -m "Recipe in the repository: nix build for the object, nix develop for the workbench"


## pilotage: a loaded Python

# — prompt workshop$
git clone https://github.com/nixos-the-declarative-system/pilotage ~/src/pilotage
cd ~/src/pilotage

git add flake.nix
nix develop
python -c "import psycopg; print(psycopg.connect().execute('SELECT current_database()').fetchone())"

uvicorn main:app

curl localhost:8000/health

exit
git add flake.lock
git commit -m "Development environment: Python 3.12, fastapi, psycopg, uvicorn"


## The client's site: a Node from another age

# — prompt workshop$
mkdir ~/src/client-site && cd ~/src/client-site
git init

git add flake.nix
nix develop
node --version
exit
git add flake.lock
git commit -m "Development environment: Node 18, pinned to nixos-24.05"


## The environment that loads itself: direnv

# — prompt workshop$
sudo nixos-rebuild test --flake /etc/nixos

cd ~/src/pilotage
echo "use flake" > .envrc
echo ".direnv/" >> .gitignore
git add .envrc .gitignore
git commit -m "The watchman's watchword: use flake"

cd ~/src/pilotage
direnv allow
python --version
cd ~
python --version

cat ~/.local/share/direnv/allow/f342d489c9c155443e188c552bbaa689775077e11bbc40ea875a928a873bb35f

cd /etc/nixos
git commit -am "personal space: direnv, the directory watchman"
sudo nixos-rebuild switch --flake /etc/nixos
