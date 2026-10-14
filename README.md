# snippets: the book's commands, and the states from before git

This repository accompanies *NixOS: The Declarative System*. It holds one
folder per chapter and per practical appendix where you type commands, named
after its number or its letter: `04-laboratory`, `19-flakes`, `F-runner`…

## The command sheets

Each folder holds a `commands.sh`: the commands of the chapter's blocks, in
order, filed under the titles of its sections, with the machine to type them
on (`# — prompt workshop$`, `# — as root`…). The whole book has 981 of them.
The short steps the prose slips in along the way (a `git commit`, a
`nixos-rebuild switch`) are not there: they stay in the book.

A sheet is meant to be **copied line by line, following the book**. It is
**not** a script to run: between two commands, the book has you read an
output, edit a file, decide what comes next. The `# ⚠ CAUTION (book)` lines
repeat the title of the boxes that precede a command able to wipe a disk or
data: reread the box first.

The values the book abridges for lack of room (store paths, digests) are
spelled out here in full: they are those of our machine. If yours differ,
follow the chapter, which teaches you to find your own. Appendices F and G
also ask you to note down your disks and your addresses before copying
anything.

Chapters 1 to 3, the glossary, the cheat sheet and the resources have you
type no command: no folder for them.

## The states from before git

Your `/etc/nixos` only goes under git in the chapter "Structuring Your
Configuration". Before that, its states live here, as folders:

- `04-laboratory/00-generated`: the file `nixos-generate-config` produces in
  the laboratory, which boots in BIOS mode; `04-laboratory/01-end-of-chapter`:
  the same, after your first changes;
- `06-closures/01-end-of-chapter` and `09-modules/01-end-of-chapter` (with
  `lab.nix`): the laboratory over the course of Part II;
- `11-installation/00-birth-certificate`: the workstation as "Installation"
  prints it in full; `11-installation/01-end-of-chapter`: at the end of the
  chapter.

"Breaking and Repairing" has no state of its own: every failure there gets
repaired, and the workstation ends the chapter as it began it. The rest, from
"Structuring Your Configuration" to the end of the book, is in the
[companion](https://github.com/nixos-the-declarative-system/companion)
repository, commit by commit.

No `hardware-configuration.nix` here: that is the observation of *your*
machine, and the book has you generate it.

## Found a typo?

Open an *issue* on this repository: your report will help the readers who
come after you.

## License

[CC0 1.0](LICENSE): copy, adapt, no strings attached.

---

**This project is independent.** It is neither affiliated with nor endorsed by
the NixOS Foundation or the NixOS community project; "NixOS" is used here only
to name the operating system the book is about. Official site of the community
project: [nixos.org](https://nixos.org).
