#!/usr/bin/env bash
#
# Dotfiles bootstrap script.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

mkdir -p "$CONFIG_DIR"
ln -sfnv "$DOTFILES_DIR/mise" "$CONFIG_DIR/mise"

mise bootstrap --only dotfiles,tools --yes "$@"
PATH="$HOME/.local/share/mise/shims:$PATH" nvim --headless '+TSInstallManaged!' +qa