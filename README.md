# My dotfiles
This directory contains the dotfiles for my system

## Requirements
Ensure you have the following installed on your system
- [Git](https://git-scm.com/)
- [Stow](https://www.gnu.org/software/stow/)

## Usage
Clone the dotfiles repo to your machine (e.g. '~/Dev/dotfiles')
        ```
$ git clone git@github.com/n4per3z/dotfiles.git
```

Back up existing configurations you with to keep within `~/.config` first.
Then use GNU stow to create symlinks
```bash
cd ~/Dev/dotfiles
stow -n -v -t ~ <app-dir>    # preview symlink for specific app (e.g. 'fish')
stow -t ~ <app-dir>          # create symlink for specific app (e.g. 'fish')
```
If a dictory already exists within `~/.config`, Stow will NOT overwrite it.
Proceed with configs you wish to use one app directory at a time.

To remove a 'stowed' package, use:
```bash
cd ~/Dev/dotfiles
stow -D -t ~ <app-dir>      # remove symlink for specific app (e.g. 'fish')
```
