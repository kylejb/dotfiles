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

# Make each installed PowerShell load windows/profile.ps1. This adds one line,
# because a PowerShell profile can hold the user's own settings.
link_powershell_profile() {
    script="$(cygpath -w "$DOTFILES/windows/profile.ps1")"
    for shell in powershell pwsh; do
        command_exists "$shell" || continue
        PROFILE_LINE="if (Test-Path '$script') { . '$script' }" "$shell" -NoProfile -Command '
            $path = $PROFILE.CurrentUserAllHosts
            $line = $env:PROFILE_LINE
            if (Test-Path $path) {
                $text = "$(Get-Content -Path $path -Raw)"
                if ($text.Contains($line)) { exit 0 }
                if ($text -and -not $text.EndsWith("`n")) { $line = "`r`n$line" }
            } else {
                New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
            }
            Add-Content -Path $path -Value $line -ErrorAction Stop
            "==> added dotfiles to $path"
        '
    done
}

link_powershell_profile

# gh reads its config from here on Windows. Only the settings are linked: gh
# writes the signed-in account to hosts.yml next to it.
safe_link "$DOTFILES/config/gh/config.yml" "$(cygpath -u "$APPDATA")/GitHub CLI/config.yml"
