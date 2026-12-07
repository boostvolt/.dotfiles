# Dotfiles

Personal macOS dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Setup

Install the configured tools:

```sh
brew install stow gh fish
```

Also install [Rex](https://www.superlogical.com/rex).

Set Fish as the default shell:

```sh
echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/fish
```

Authenticate GitHub CLI and select SSH without uploading a new key:

```sh
gh auth login --hostname github.com --git-protocol ssh --web --skip-ssh-key
```

Clone and install:

```sh
git clone git@github.com:boostvolt/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
make dry-run
make install
exec fish
```

## Commands

```sh
make install  # Install or refresh symlinks
make dry-run  # Preview changes
make check    # Validate Fish syntax
```
