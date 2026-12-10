#!/usr/bin/env bash
# Update plugins and theme to their latest upstream versions.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

git -C "$REPO_DIR" submodule update --init --remote --recursive
"$REPO_DIR/plugin/fzf/install" --bin

echo
echo "Submodules updated. Commit the new versions with:"
echo "  git -C \"$REPO_DIR\" commit -am 'upgrade submodules'"
