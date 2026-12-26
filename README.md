# Prisme

A dark glass theme for [Omarchy](https://omarchy.org): clear system colours, a
thin light rim around windows and menus, and four abstract wallpapers. Includes
a VS Code colour theme.

![Prisme with Glassy Windows on: two terminals over the glass-chip wallpaper](preview.png)

Taken with Glassy Windows on. The top bar, the rounded corners and the window
title bars shown here are not part of the theme.

## Install

```bash
omarchy theme install https://github.com/Foufou-exe/omarchy-prisme-theme
```

## Turn on the glass

A theme installed from a repository cannot turn blur on. With these two
Omarchy settings, menus are blurred and windows become see-through. Terminals
may be see-through without blur.

```bash
omarchy hyprland window transparency glassy
omarchy hyprland corners rounded
```

To undo them, open Appearance in the Omarchy menu and pick what you had before.

Tested with Omarchy 4.6.3.

## Wallpapers

From [GNOME Backgrounds](https://gitlab.gnome.org/GNOME/gnome-backgrounds) 51.0.1
(dark variants), licensed
[CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).

| File | Title | Author | Changes |
| --- | --- | --- | --- |
| `1-glass-chip.webp` | glass-chip | Jakub Steiner, 2024 | Converted to WebP, resized |
| `2-amber.webp` | amber | David Lapshin, 2023 | Converted to WebP, resized |
| `3-sheet.webp` | sheet | Jakub Steiner, 2024 | Converted to WebP, resized |
| `4-blobs.webp` | blobs | Jakub Steiner, 2022 | Rendered from SVG to WebP |

The converted files stay under CC BY-SA 3.0.

## License

The theme's configuration files are under the [MIT license](LICENSE). The
wallpapers are not: see above.
