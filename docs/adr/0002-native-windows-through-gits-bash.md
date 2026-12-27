# Native Windows through Git's bash

**Status:** accepted

Windows is a development machine in its own right (C++ and game projects need its
native toolchain), so these dotfiles set it up directly as well as through WSL.
The same POSIX `sh` scripts run there, using the bash that ships with Git for
Windows. Git is needed anyway, so this keeps the zero-dependency rule of
[ADR 0001](0001-bespoke-posix-sh-over-dotfiles-manager.md).

## Considered options

- **WSL only**: the previous answer. It leaves PowerShell and native Git without
  any setup.
- **A parallel PowerShell implementation**: a second copy of the linking, profile
  and rendering logic to keep in step.
- **A dotfiles manager**: declined for the reasons in ADR 0001.

## Consequences

- Real symlinks need Windows Developer Mode. `dot -a` stops and says so when it is
  off, because Git's bash would otherwise make copies that silently go stale.
- PowerShell is used only where Windows requires it: `installer.ps1`,
  `windows/profile.ps1`, and the step in `windows/apply.sh` that adds the profile
  line.
- `topic_applies` in `utils.sh` lists the topics that don't apply to an OS.
- Windows and WSL each need their own clone, because rendered files such as
  `config/git/config.local` differ between them.
- Scripts must be checked out with LF line endings; `.gitattributes` enforces it.
