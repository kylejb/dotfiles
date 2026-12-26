#!/bin/sh

set -e

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

# shellcheck source=/dev/null
. "${DOTFILES}/utils.sh"

if is_windows && ! command_exists code; then
    info 'VS Code is not installed. Skipping its extensions...'
    exit 0
fi

# Settings are linked by vscode/apply.sh; this only installs extensions.
echo "Installing VSCode extensions. This may take a minute..."
while IFS= read -r extension; do
    code --force --install-extension "$extension" </dev/null
done <"${DOTFILES}/vscode/extensions.txt"
