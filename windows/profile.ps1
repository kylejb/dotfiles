# Loaded by the line windows/apply.sh adds to the PowerShell profile. Keep this
# file ASCII: Windows PowerShell 5.1 misreads UTF-8 without a BOM.

$DotfilesRoot = Split-Path $PSScriptRoot

function dot { & "$DotfilesRoot\bin\dot.cmd" @args }

if (Get-Command starship -ErrorAction SilentlyContinue) {
    Invoke-Expression (&starship init powershell)
}

# The shortcuts from git/aliases.zsh with a w prefix, because PowerShell already
# uses gc, gl, gp and gcb.
function wgb { git branch @args }
function wgc { git commit @args }
function wgd { git diff '--output-indicator-new= ' '--output-indicator-old= ' @args }
function wge { git edit-new @args }
function wgl { git pull --prune @args }
function wgp { git push origin HEAD @args }
function wgs { git status -sb @args }
function wgac { git add -A; if ($LASTEXITCODE -eq 0) { git commit -m @args } }
function wgca { git commit -a @args }
function wgcb { git copy-branch-name @args }
function wgco { git checkout @args }
function wglog {
    git log --graph '--pretty=format:%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative @args
}
function wprune {
    git fetch --all -p
    git for-each-ref '--format=%(refname:short) %(upstream:track)' refs/heads |
        Where-Object { $_ -match ' \[gone\]$' } |
        ForEach-Object { git branch -D ($_ -split ' ')[0] }
}
