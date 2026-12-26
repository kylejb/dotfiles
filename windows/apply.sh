#!/bin/sh
# Windows-only config. Runs only on Windows: see topic_applies in utils.sh.
set -e

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

# shellcheck source=/dev/null
. "${DOTFILES}/utils.sh"

# ~/.gitconfig beats this repo's Git config. It's the user's file, so name the
# settings that differ and leave it alone. Names only: values can be private.
report_gitconfig_overrides() {
    [ -f "$HOME/.gitconfig" ] || return 0
    overrides="$({
        git config --file "$DOTFILES/config/git/config" --includes --list
        echo
        git config --file "$HOME/.gitconfig" --list
    } | awk -F= '
        BEGIN { file = 1 }
        $0 == "" { file = 2; next }
        { value[file, $1] = value[file, $1] "\n" $0; if (file == 2) names[$1] }
        END { for (n in names) if ((1, n) in value && value[1, n] != value[2, n]) print "    " n }
    ' | sort)"
    [ -z "$overrides" ] ||
        warn "$(printf '%s\n%s' "~/.gitconfig overrides these settings from dotfiles:" "$overrides")"
}

report_gitconfig_overrides
