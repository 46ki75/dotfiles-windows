# dotfiles-windows

Native Windows dotfiles managed with [chezmoi](https://www.chezmoi.io/quick-start/). For WSL, Linux, and macOS, use [dotfiles](https://github.com/46ki75/dotfiles) instead.

## First install

In PowerShell 7, [install chezmoi](https://www.chezmoi.io/install/) with `winget install --id twpayne.chezmoi --exact`. Reopen PowerShell if `chezmoi` isn't on `PATH`.

```powershell
chezmoi init 46ki75/dotfiles-windows
chezmoi diff
```

Review the diff and back up or merge any existing files you want to keep. Then run:

```powershell
chezmoi apply
chezmoi verify
```

## What gets installed

[The source root](https://www.chezmoi.io/reference/special-files/chezmoiroot/) is `home/`. Chezmoi writes regular files under `$HOME`, not symlinks. Install the applications and fonts separately.

| Configuration                                         | Destination relative to `$HOME`                                                                           |
| ----------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| PowerShell 7 console profile                          | `Documents\PowerShell\Microsoft.PowerShell_profile.ps1`                                                   |
| Starship and three minimal prompts                    | `.config\starship*.toml`                                                                                  |
| LazyVim and the Ikuma colorscheme                     | `AppData\Local\nvim`                                                                                      |
| [Neovide fonts](https://neovide.dev/config-file.html) | `AppData\Roaming\neovide\config.toml`                                                                     |
| Shared agent instructions                             | `AGENTS.md`, `.claude\CLAUDE.md`, `.codex\AGENTS.md`, `.config\opencode\AGENTS.md`, `.pi\agent\AGENTS.md` |

- **PowerShell:** Restart the shell after installing [Starship](https://starship.rs/guide/). If OneDrive redirects Documents, check [`$PROFILE`](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_profiles). If it points elsewhere, add `. "$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"` to that profile.
- **Neovim:** Start `nvim` with Git on `PATH` to bootstrap LazyVim. Neovide uses DM Mono Light, Symbols Nerd Font Mono, and Zen Kaku Gothic New.

## Manual updates

Edit a source file with `chezmoi edit "$HOME\.config\starship.toml"`, then run `chezmoi diff` and `chezmoi apply`. To keep changes an application made directly to a managed file, import them before applying again. For example, after a plugin update:

```powershell
chezmoi add "$env:LOCALAPPDATA\nvim\lazy-lock.json"
```

Run `chezmoi cd` to review, commit, and push changes with Git. Run `exit` to return to your shell. On another Windows machine, `chezmoi update` pulls **and applies** the changes.

Read [CONTRIBUTING.md](CONTRIBUTING.md) before making changes.
