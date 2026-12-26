#!/bin/sh
# Install packages with winget, the counterpart of Homebrew on macOS.
set -e

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

while IFS= read -r package; do
    if winget list --exact --id "$package" --source winget </dev/null >/dev/null 2>&1; then
        echo "$package already installed"
    else
        winget install --exact --id "$package" --source winget </dev/null
    fi
done <"${DOTFILES}/windows/packages.txt"
