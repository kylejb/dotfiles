#!/bin/sh
# Install packages with winget, the counterpart of Homebrew on macOS.
set -e

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

# shellcheck source=/dev/null
. "${DOTFILES}/utils.sh"

for package in GitHub.cli Starship.Starship; do
    if winget list --exact --id "$package" >/dev/null 2>&1; then
        echo "$package already installed"
    else
        winget install --exact --id "$package" --source winget
    fi
done
