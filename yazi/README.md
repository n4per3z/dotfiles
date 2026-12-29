# Yazi

Stow this package with `stow -t ~ yazi` to install the Yazi config under
`~/.config/yazi`.

Yazi can use the terminal's ANSI colors, so it may already look in sync with
Omarchy without a Yazi-specific theme. The `[flavor]` setting in
`.config/yazi/theme.toml` selects a Yazi flavor; flavors are separate
`flavor.toml` files and are not the same thing as the terminal palette.

For a generated Omarchy flavor, also stow the top-level `omarchy` package.
Omarchy renders `yazi-flavor.toml` from the active palette, and the theme-set
hook links that file into `~/.config/yazi/flavors/system.yazi/flavor.toml`.
Switch Omarchy themes once after stowing both packages to generate the file.

The generated `system.yazi` directory is ignored by Git. Existing downloaded
flavors can remain installed; Yazi uses the flavor selected in `theme.toml`.
