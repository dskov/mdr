# mdr

**m**ark**d**own **r**eader — or, when it's doing its job, **m**ort **d**e **r**ire.

A tiny CLI that opens Markdown files in your browser through a single self-contained
`index.html` viewer: sidebar file list, GitHub-flavored rendering, Mermaid diagrams,
light/dark themes, and PDF export via the browser's print dialog.

## Requirements

Python 3.6+, no third-party packages — `bin/mdr` only uses the standard library.
No `requirements.txt` needed. Rendering (marked.js, Mermaid) is loaded from a CDN
by `assets/index.html`, not Python.

## Usage

```
mdr                          # no args: opens straight into edit mode, ready to paste
mdr README.md
mdr *.md
mdr *                        # non-.md files are silently ignored
mdr some_dir                 # recurses into the directory for .md files
mdr docs/GLOSSARY.md         # also loads any local .md files it links to/from
mdr notes.md changelog.md    # multiple explicit files, opened into one sidebar
```

Any Markdown link in an opened file that points to another local `.md` file is
followed automatically, even if you didn't pass that file as an argument, so
cross-referenced docs (e.g. a shared glossary) open correctly inside the viewer
instead of 404ing. Click the 🖨️ icon to export the current file to PDF via
your browser's print dialog.

## Install

Symlink `bin/mdr` onto your `PATH` via `~/bin`:

```
./install.sh
```

Re-run it any time; it just refreshes the symlink. To link somewhere other than
`~/bin`, set `MDR_BIN_DIR`:

```
MDR_BIN_DIR=/usr/local/bin ./install.sh
```

Make sure that directory is on your `PATH` (the installer will warn you if it isn't).

## Project layout

```
bin/mdr             # the CLI entry point
assets/index.html   # the viewer template mdr injects data into
install.sh           # symlinks bin/mdr into ~/bin
```

`bin/mdr` locates `assets/index.html` relative to its own real path (following
symlinks), so the `~/bin/mdr` symlink created by `install.sh` keeps working no
matter where the repo lives. To point it at a different template entirely, set
`MDR_INDEX_HTML` to a full path.
