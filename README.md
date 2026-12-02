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

## Requirements

This project targets macOS 26 (Tahoe) on Apple Silicon. The Touch ID step is skipped automatically on older macOS versions that do not provide the required PAM template.

The script is safe to rerun. Run it as your normal user; it requests the sudo password only for Touch ID and `/etc/hosts`.

### Fresh vs. existing Macs

The script is written for a fresh macOS installation. It also runs on a Mac that is already set up, but it does not adapt to the existing configuration:

- Existing dotfiles (`~/.zshrc`, `~/.gitconfig`, `~/.ssh/config`, and others) are moved to `*.backup.<timestamp>` and replaced with links to this repository. Settings that are only in the old files stop applying until you move them into the `*.local` files.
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
