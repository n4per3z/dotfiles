# My dotfiles
This directory contains the dotfiles for my system

## Requirements
Ensure you have the following installed on your system
- [Git](https://git-scm.com/)
- [Stow](https://www.gnu.org/software/stow/)

## Usage
Clone the dotfiles repo to your machine, for instance ~/Dev/dotfiles
```
$ git clone git@github.com/nandrez/dotfiles.git
```

then use GNU stow to create symlinks
```
$ stow -t ~ ./dotfiles
```

or update an existing directory structure using
```
$ stow -t --adopt ~ ./dotfiles
```
