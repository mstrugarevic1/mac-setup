<p align="center">
  <img src="assets/mac-setup-logo.png" alt="mac-setup logo" width="320">
</p>

# mac-setup

My personal macOS bootstrap script for an Apple Silicon DevOps workstation. Targets macOS 26 and 27.

## Usage

Install Xcode Command Line Tools and [Homebrew](https://brew.sh), then:

```bash
xcode-select --install
git clone https://github.com/mstrugarevic1/mac-setup.git ~/.mac-setup
cd ~/.mac-setup
./setup.sh
```

Run as your normal user, not with `sudo`. The script is safe to rerun.

## What it does

- Installs packages and applications from `Brewfile`.
- Installs Oh My Zsh, links dotfiles, and sets zsh as the login shell.
- Links `bin/*.sh` into `~/.local/bin` without the `.sh` suffix.
- Applies macOS preferences from `macos/defaults.sh`.
- Enables Touch ID for `sudo`.
- Replaces `/etc/hosts` with the [StevenBlack](https://github.com/StevenBlack/hosts) blocklist. The original is saved to `/etc/hosts.orig`. Refresh with `update-hosts`.
- Sets Chrome bookmarks and extensions, VSCodium extensions, and `ai-safe.sh`.

## Layout

| Repository | Linked to |
| --- | --- |
| `dotfiles/zsh/` | `~/.zshrc`, `~/.zprofile` |
| `dotfiles/git/` | `~/.config/git/` |
| `dotfiles/tmux/` | `~/.config/tmux/` |
| `dotfiles/ghostty/` | `~/.config/ghostty/` |
| `dotfiles/helix/` | `~/.config/helix/` |
| `dotfiles/vim/` | `~/.vimrc`, `~/.vim/` |
| `dotfiles/ssh/` | `~/.ssh/config` |

Machine-specific settings and secrets go in `*.local` files, created once from `local/*.example` and not tracked. Shell changes apply after `sz` (`exec zsh`).

## Updating

```bash
cd ~/.mac-setup && git pull --ff-only && ./setup.sh
brew update && brew upgrade
omz update
```

Packages removed from `Brewfile` are not uninstalled. Remove them with `brew uninstall`. Avoid `brew bundle cleanup`, which removes everything not listed in `Brewfile`.

## Existing Macs

Written for a fresh install. On a Mac that is already set up:

- Existing dotfiles are moved to `*.backup.<timestamp>` and replaced with links.
- Current macOS preferences and `/etc/hosts` are overwritten.
- `brew bundle` fails if an app from `Brewfile` was installed without Homebrew. Remove that copy and rerun.
