# Superfile

The Omarchy template generates `superfile-system.toml`, and the theme-set
hook links it to `~/.config/superfile/theme/system.toml`. Set
`theme = "system"` in Superfile's local `config.toml` to use it. Keep the
rest of that config local so this package does not replace machine-specific
settings.

Stow this package and the top-level `omarchy` package, then switch Omarchy
themes once to generate the theme. Superfile's config and theme directories
differ on macOS, so this integration currently targets Omarchy on Linux.
