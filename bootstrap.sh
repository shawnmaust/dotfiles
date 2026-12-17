#!/bin/bash
# Fresh Mac setup. See SETUP.md for the full checklist.
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/shawnmaust/dotfiles/main/bootstrap.sh)"
set -euo pipefail

if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish installing the Command Line Tools, then re-run this script."
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

brew install chezmoi

# HTTPS clone: SSH keys don't exist yet on a fresh machine
chezmoi init --apply --source "$HOME/dotfiles" https://github.com/shawnmaust/dotfiles.git
