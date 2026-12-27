#!/bin/sh
# Link the GitHub CLI settings. Only config.yml is linked: gh writes the
# signed-in account to hosts.yml next to it, which must stay out of the repo.
set -e

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

# shellcheck source=/dev/null
. "${DOTFILES}/utils.sh"

if is_windows; then
    gh_dir="$(cygpath -u "$APPDATA")/GitHub CLI"
else
    gh_dir="$HOME/.config/gh"
fi

safe_link "$DOTFILES/config/gh/config.yml" "$gh_dir/config.yml"
