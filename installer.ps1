# First-time install on native Windows, from a normal (not elevated) PowerShell.
# macOS, Linux and WSL use installer.sh.
#
# Keep this file ASCII. It runs through Invoke-Expression in the user's own
# session, so it uses throw, never exit, which would close their window.

function Install-Dotfiles {
    $ErrorActionPreference = 'Stop'
    $dotfiles = Join-Path $HOME '.dotfiles'

    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        winget install --exact --id Git.Git --source winget
        # This session's PATH predates the Git install.
        $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
            [Environment]::GetEnvironmentVariable('Path', 'User')
        if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'Git is not installed.' }
    }

    if (-not (Test-Path $dotfiles)) {
        # Clone over HTTPS because SSH is not set up yet, then use SSH from here on.
        git clone https://github.com/kylejb/dotfiles.git $dotfiles
        if ($LASTEXITCODE -ne 0) { throw 'Could not download the dotfiles.' }
        git -C $dotfiles remote set-url origin git@github.com:kylejb/dotfiles.git
    }

    & "$dotfiles\bin\dot.cmd" --install
    if ($LASTEXITCODE -ne 0) { throw 'dot --install failed; see the messages above.' }
}

Install-Dotfiles
