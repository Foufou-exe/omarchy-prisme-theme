# Prisme

A dark glass theme for [Omarchy](https://omarchy.org): clear system colours, a
thin light rim around windows and menus, and four abstract wallpapers, the first
with a short intro video. Includes a VS Code colour theme.

![Prisme with glass on: four terminals around the glass-chip wallpaper, showing code, a system monitor, the palette and a git log](preview.png)

Taken with Glassy Windows on and the [Foot setting](#blur-the-terminals-too)
below. The top bar, the rounded corners and the window title bars shown here are
not part of the theme.

## Install

```bash
omarchy theme install https://github.com/Foufou-exe/omarchy-prisme-theme
```

Prefer this address to an install by name (`omarchy theme install prisme`, from
the theme marketplace). An install by name keeps the palette and the wallpapers
but not `shell.toml` or `vscode-theme.json`: menus and pop-ups are then solid,
and VS Code gets colours generated from the palette.

## Turn on the glass

A theme installed from a repository cannot turn blur on. With these two
Omarchy settings, menus are blurred and windows become see-through.

```bash
omarchy hyprland window transparency glassy
omarchy hyprland corners rounded
```

To undo them, open Appearance in the Omarchy menu and pick what you had before.

<img src="docs/menu.webp" width="60%" alt="The Omarchy menu as frosted glass over the glass-chip wallpaper">

The menu with Glassy Windows and the Foot setting below. The screen dims while it
is open.

### Blur the terminals too

Glassy Windows alone does not blur Foot, Omarchy's default terminal: Foot's own
background has to be see-through as well. Add these lines at the end of
`~/.config/foot/foot.ini`, then open a new terminal:

```ini
[colors-dark]
alpha=0.8
```

This is a Foot setting, so it applies to every theme, and with Glassy Windows off
terminals are see-through without blur. After a theme or transparency change,
terminals that are already open can turn solid again until you reopen them. To
undo it, remove the two lines.

Tested with Omarchy 4.6.3.

## Wallpapers

From [GNOME Backgrounds](https://gitlab.gnome.org/GNOME/gnome-backgrounds) 51.0.1
(dark variants), licensed
[CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).

<img src="docs/wallpaper-1.webp" width="24%" alt="glass-chip: glass petals on black">
<img src="docs/wallpaper-2.webp" width="24%" alt="amber: a soft red, violet and blue gradient">
<img src="docs/wallpaper-3.webp" width="24%" alt="sheet: violet ribbons on deep blue">
<img src="docs/wallpaper-4.webp" width="24%" alt="blobs: layered red and plum waves">

| File | Title | Author | Changes |
| --- | --- | --- | --- |
| `1-glass-chip.webp` | glass-chip | Jakub Steiner, 2024 | Converted to WebP, resized |
| `2-amber.webp` | amber | David Lapshin, 2023 | Converted to WebP, resized |
| `3-sheet.webp` | sheet | Jakub Steiner, 2024 | Converted to WebP, resized |
| `4-blobs.webp` | blobs | Jakub Steiner, 2022 | Rendered from SVG to WebP |
| `intros/1-glass-chip.mp4` | glass-chip | Jakub Steiner, 2024 | Animated: colour channels split and rejoin, fade and zoom |

The intro lasts three seconds. With animations on, Omarchy plays it at login and
when you switch to Prisme.

The converted files, the intro, their thumbnails and the screenshots that show
them stay under CC BY-SA 3.0.

## License

The theme's configuration files are under the [MIT license](LICENSE). The
wallpapers are not: see above.
