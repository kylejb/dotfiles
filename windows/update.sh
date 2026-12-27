#!/bin/sh
# Git isn't in packages.txt: dot runs inside Git's own bash, which can't replace
# itself.

export DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

status=0
while IFS= read -r package; do
    # 43 is winget's "already up to date" (0x8A15002B, cut to one byte by sh).
    winget upgrade --exact --id "$package" --source winget </dev/null || [ $? -eq 43 ] || status=1
done <"${DOTFILES}/windows/packages.txt"
exit "$status"
