# A · The Nix Language in Depth — the appendix's commands
# A sheet to copy line by line while following the book, NOT a script to run.
# Values the book elides for lack of space are spelled out here in full:
# they are those of the book's machine. If yours differ (store paths,
# digests), follow the appendix, which teaches you to find your own.

## The bench: nix repl, with nixpkgs at hand

nix repl nixpkgs
# — prompt nix-repl>
pkgs = legacyPackages.x86_64-linux

builtins.attrNames builtins
:doc builtins.intersectAttrs


## Application, savored: currying

# — prompt nix-repl>
add = a: b: a + b
add 40
(add 40) 2

map (add 40) [ 1 2 3 ]

builtins.functionArgs ({ width, height ? 1, ... }: width * height)


## Laziness: nothing is computed until someone looks

# — prompt nix-repl>
let alarm = throw "siren"; in "all is well"
{ a = throw "siren"; b = 2; }.b

{ deep = { hidden = throw "siren"; }; }
:p { deep = { hidden = throw "siren"; }; }

naturals = let f = n: { value = n; next = f (n + 1); }; in f
(naturals 0).next.next.value


## Recursion: rec, if, and why to prefer let

# — prompt nix-repl>
rec { version = "1.2.0"; name = "tomate-${version}"; }

let fact = n: if n < 2 then 1 else n * fact (n - 1); in fact 5

v = rec { version = "1.2.0"; name = "tomate-${version}"; }
(v // { version = "2.0.0"; }).name


## The fixed point: the same idea, met twice

# — prompt nix-repl>
fix = f: let x = f x; in x

fix (self: { a = 1; b = self.a + 1; })

recipe = self: { a = 1; b = self.a + 1; }
fix (self: recipe self // { a = 10; })

layer = final: prev: { a = 10; }
fix (self: recipe self // layer self (recipe self))


## callPackage, taken apart

# — prompt nix-repl>
call = f: extras: f (builtins.intersectAttrs (builtins.functionArgs f) pkgs // extras)

recipe = { curl, jq, title ? "report" }: "${title}: ${curl.pname} + ${jq.pname}"
call recipe { }
call recipe { title = "probe"; }


## Scopes: who sees what

# — prompt nix-repl>
let git = "mine"; in with pkgs; git

with { x = "outer"; }; with { x = "inner"; }; x


## The author's pitfalls

# — prompt nix-repl>
:p { a.x = 1; } // { a.y = 2; }

6/3
6 / 3

"${./page.html}"

''echo ''${HOME}''

{ a = null; } ? a
{ a = 1; }.b.c or "nothing"
