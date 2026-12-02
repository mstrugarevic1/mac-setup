<p align="center">
  <img src="assets/mac-setup-logo.png" alt="mac-setup logo" width="320">
</p>

# mac-setup

My personal macOS bootstrap script for setting up an Apple Silicon DevOps workstation.

## What it does

- Installs command-line tools and applications from `Brewfile`.
- Installs Oh My Zsh, links tracked dotfiles, backs up existing targets, and sets zsh as the login shell.
- Links the `bin/` utility scripts for DevOps work into `~/.local/bin`.
- Applies macOS preferences.
- Enables Touch ID authentication for `sudo` when supported.
- Replaces `/etc/hosts` with the [StevenBlack hosts](https://github.com/StevenBlack/hosts) list to block ads, trackers, and malware domains system-wide. The list is installed only if every entry points to a loopback or null address. The original is saved once to `/etc/hosts.orig`. Run `update-hosts` to refresh the list.
- Configures Chrome bookmarks and offers extensions on the next launch; they can be declined or removed in Chrome.
- Downloads `ai-safe.sh` from a pinned commit and verifies its SHA-256 checksum.
- Installs VSCodium extensions.

## Layout

`dotfiles/` holds one folder per tool. `setup.sh` links each file to the path the tool reads:

| Repository | Home |
| --- | --- |
| `dotfiles/zsh/zshrc`, `zprofile` | `~/.zshrc`, `~/.zprofile` (`aliases.zsh` and `functions.zsh` are sourced from the repository) |
| `dotfiles/git/config`, `ignore` | `~/.config/git/` |
| `dotfiles/tmux/tmux.conf` | `~/.config/tmux/tmux.conf` |
| `dotfiles/ghostty/config.ghostty` | `~/.config/ghostty/config.ghostty` |
| `dotfiles/helix/config.toml` | `~/.config/helix/config.toml` |
| `dotfiles/vim/` | `~/.vimrc`, `~/.vim/colors/` |
| `dotfiles/ssh/config` | `~/.ssh/config` |
| `bin/*.sh` | `~/.local/bin/` (without `.sh`) |

Machine-specific overrides are created once from `local/*.example` and never tracked.

## Shell configuration

| What | File |
| --- | --- |
| Aliases | `dotfiles/zsh/aliases.zsh` |
| Functions | `dotfiles/zsh/functions.zsh` |
| Environment, PATH, plugins, prompt | `dotfiles/zsh/zshrc` |
| Homebrew and login-shell PATH | `dotfiles/zsh/zprofile` |
| Machine-specific values and secrets | `~/.zshrc.local` (not tracked) |

`~/.zshrc` is a link into the repository, so edits to these files apply without rerunning `setup.sh`. Load them in the current terminal with:

```bash
sz          # alias for: exec zsh
```

`exec zsh` replaces the running shell with a new one. It is preferred over `source ~/.zshrc`, which runs Oh My Zsh initialization a second time in the same shell. Changes to `zprofile` need a new terminal tab or `exec zsh -l`.

## Updating

Pull changes and rerun the script. It is safe to rerun: existing links are kept, new ones are added, and old links from earlier layouts are removed.

```bash
cd ~/.mac-setup
git pull --ff-only
./setup.sh
```

`setup.sh` installs new `Brewfile` entries but does not upgrade installed ones. Upgrade packages and Oh My Zsh separately:

```bash
brew update && brew upgrade
omz update
```

`setup.sh` does not remove packages dropped from `Brewfile`; uninstall them with `brew uninstall`, for example `brew uninstall --cask kitty`. Avoid `brew bundle cleanup` unless everything installed is listed in `Brewfile`: it uninstalls every package that is not.

## Requirements

This project targets macOS 26 (Tahoe) on Apple Silicon. The Touch ID step is skipped automatically on older macOS versions that do not provide the required PAM template.

The script is safe to rerun. Run it as your normal user; it requests the sudo password only for Touch ID and `/etc/hosts`.

### Fresh vs. existing Macs

The script is written for a fresh macOS installation. It also runs on a Mac that is already set up, but it does not adapt to the existing configuration:

- Existing dotfiles (`~/.zshrc`, `~/.config/git/config`, `~/.ssh/config`, and others) are moved to `*.backup.<timestamp>` and replaced with links to this repository. Settings that are only in the old files stop applying until you move them into the `*.local` files.
- `macos/defaults.sh` overwrites the current macOS preferences.
- `/etc/hosts` is replaced. Custom entries from the original file are not carried over; they stay only in `/etc/hosts.orig`.
- `brew bundle` stops the setup if an application from `Brewfile` was already installed without Homebrew (for example, dragged into `/Applications`). Remove that copy or the Brewfile entry, then run the script again.
- Chrome bookmarks are imported only if Chrome has never been started.

## Usage

Requires Xcode Command Line Tools and Homebrew. Review and customize `Brewfile`, `setup.sh`, and `macos/defaults.sh` before running.

Install Xcode Command Line Tools:

```bash
xcode-select --install
```

After the installation finishes, install Homebrew:

```bash
/bin/bash -c "$(curl -fsSL \
  https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then clone the repository and run the setup script:

```bash
git clone https://github.com/mstrugarevic1/mac-setup.git ~/.mac-setup
cd ~/.mac-setup
./setup.sh
```

Run the script as your normal user, not with `sudo`.
