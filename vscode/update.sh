#!/bin/sh

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

echo "Updating VSCode extensions..."
while IFS= read -r extension; do
    code --force --install-extension "$extension" </dev/null
done <"${DOTFILES}/vscode/extensions.txt"
