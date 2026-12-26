#!/bin/sh
# Git is left out: dot runs inside Git's own bash, which can't replace itself.

for package in GitHub.cli Starship.Starship; do
    winget upgrade --exact --id "$package" --source winget
done
