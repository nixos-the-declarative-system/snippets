# 07 · The Nix Language: Survival Kit — the chapter's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the chapter, which teaches you to find your own.

## The linguist's bench: nix repl

nix repl
# — prompt nix-repl>
1 + 1                  # two integers
"NixOS " + "26.05"     # two strings
"NixOS " + 26.05       # string + float: refused
443 == 80              # this comparison produces a boolean
[ 1 2 3 ]              # a list


## The attrset: the universal building block

# — prompt nix-repl>
{ domain = "example.org"; port = 443; }
{ server = { port = 443; }; }
:p { server = { port = 443; }; }
{ server = { port = 443; }; }.server.port


## Functions: a colon, and that is all

# — prompt nix-repl>
double = x: x * 2
double 21

area = { width, height ? 1 }: width * height
area { width = 6; height = 7; }
area { width = 6; }

add = a: b: a + b
add 40 2


## let, with, inherit: the three writing shortcuts

# — prompt nix-repl>
let port = 8080; in "listening on ${toString port}"


## Trial by fire: reading your configuration again

cat /etc/nixos/configuration.nix
