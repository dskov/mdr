#!/usr/bin/env bash
# Symlinks bin/mdr into ~/bin so `mdr` is on your PATH.
# Safe to re-run; it will refresh the symlink if it already exists.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${MDR_BIN_DIR:-$HOME/bin}"

mkdir -p "$target_dir"
ln -sf "$repo_root/bin/mdr" "$target_dir/mdr"

echo "Linked $target_dir/mdr -> $repo_root/bin/mdr"

case ":$PATH:" in
  *":$target_dir:"*) ;;
  *) echo "Note: $target_dir is not on your PATH. Add it in your shell rc, e.g.:" \
       && echo "  export PATH=\"$target_dir:\$PATH\"" ;;
esac
