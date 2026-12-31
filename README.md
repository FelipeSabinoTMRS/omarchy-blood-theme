# Blood for Omarchy

A dark, minimalist [Omarchy](https://omarchy.org/) theme inspired by the [Blood programming language](https://blood-lang.org/). It combines near-black surfaces and deep wine-red wallpapers with crimson accents, and includes an animated astronaut wallpaper.

Built for **Omarchy 4.6.1**. Omarchy generates the configurations for your terminal, window borders, bar, menus, notifications, editors, and other apps from a single file, [`colors.toml`](colors.toml).

![Blood theme preview](preview.png)

![Blood wallpapers: drop, wordmark, and astronaut](screenshots/wallpapers.png)

## Install

```bash
omarchy theme install https://github.com/FelipeSabinoTMRS/omarchy-blood-theme
```

Omarchy installs the theme into `~/.config/omarchy/themes/blood` and applies it. To switch back to it later:

```bash
omarchy theme set blood
```

## Palette

| Key | Hex |
|---|---|
| accent | `#dc1f3a` |
| background | `#0a0a0a` |
| dark_background | `#090909` |
| darker_background | `#050505` |
| lighter_background | `#1c1c1c` |
| foreground | `#f2f2f2` |
| bright_foreground | `#ffffff` |
| light_foreground | `#a2a2a2` |
| dark_foreground | `#686868` |
| muted | `#686868` |
| selection | `#dc1f3a` |
| selection_foreground | `#ffffff` |
| red | `#f23652` |
| bright_red | `#ff4763` |
| orange | `#e84c61` |
| yellow | `#d1bc8c` |
| bright_yellow | `#ffe6a3` |
| green | `#9ccb7e` |
| bright_green | `#d8fcf0` |
| cyan | `#9ff0d0` |
| bright_cyan | `#9ff0d0` |
| blue | `#c5b0ce` |
| bright_blue | `#f1d5e3` |
| magenta | `#cdb8ff` |
| bright_magenta | `#ff93ae` |
| brown | `#4b1a26` |

Wallpaper glow: `#1c070b`, fading into the dark background. Active window borders use a gradient from `#dc1f3a` to `#f23652`; inactive borders are `#262626` at about 67% opacity.

The default Blood website palette has no blue. The blue, cyan, and magenta terminal colors use the mint, plum, pink, and lavender tones of the site's kawaii mode.

## Wallpapers

Cycle through the included wallpapers with `Super + Ctrl + Space` or `omarchy theme bg next`.

| Wallpaper | Description |
|---|---|
| `backgrounds/1-blood-drop.png` | 4K still with a small red drop |
| `backgrounds/2-blood-wordmark.png` | 4K still with the blood drop and BLOOD wordmark |
| `backgrounds/3-blood-astronaut.mp4` | 1440p, 10-second looping astronaut animation |
| `backgrounds/3-blood-astronaut.png` | Still frame of the astronaut |

### Animated astronaut

The animation plays through Omarchy's built-in wallpaper engine, `owe`, and pauses when an application is fullscreen. With the Blood theme active, run:

```bash
# Start the animated astronaut
~/.config/omarchy/themes/blood/animated-wallpaper.sh start

# Switch to the still image of the astronaut
~/.config/omarchy/themes/blood/animated-wallpaper.sh static

# Stop the animation by switching to the blood drop wallpaper
~/.config/omarchy/themes/blood/animated-wallpaper.sh stop
```

## Neovim

For security, themes installed from Git with `omarchy theme install` do not apply `neovim.lua` or other Lua files. No manual action is needed: Omarchy generates the Neovim colors from `colors.toml` using its aether.nvim template.

## Selection and text caret

Selected text is highlighted in Blood red `#dc1f3a` with white text (contrast 4.9:1). This comes from `selection` and `selection_foreground` in [`colors.toml`](colors.toml), so it applies to the terminals (Alacritty, Foot, Kitty, Ghostty), Neovim's Visual mode, Helix, VS Code, Obsidian, and btop's selected row.

Omarchy 4.6.1 has no theme key for the text caret color: terminals and Neovim get a white caret from `bright_foreground`. The caret shape is also a setting of each app, not of the theme. Both are handled by the extras script below.

## Extras: red selection in GTK apps, thin red caret, red pointer

`omarchy theme install` copies the theme, but it does not run anything from it. The extras live in [`extras/`](extras/) and are installed by a script you run yourself:

```bash
~/.config/omarchy/themes/blood/extras/apply-blood-extras.sh
```

The script runs as your user, never uses sudo, and only changes files under your home directory. It is safe to run more than once. Before its first change to a file, it saves the original in `~/.local/state/blood-extras/backup/`. It adds marked blocks (`>>> blood-extras >>>` ... `<<< blood-extras <<<`) instead of rewriting your settings.

What it installs:

| Where | Change |
|---|---|
| `~/.config/gtk-3.0/gtk.css`, `~/.config/gtk-4.0/gtk.css` | Red selection with white text, red text caret in GTK 3 and GTK 4 apps |
| `~/.config/foot/foot.ini` | Thin red beam caret (`style=beam`, `beam-thickness=1px`) |
| `~/.config/alacritty/alacritty.toml` | Thin red beam caret |
| `~/.config/kitty/kitty.conf` | Thin red beam caret |
| `~/.config/ghostty/config` | Thin red bar caret |
| `~/.config/nvim/after/plugin/blood-extras.lua` | Thin red bar caret (`guicursor` `ver25`), red Visual selection |
| `~/.local/share/icons/Blood-Adwaita` | Mouse pointer with red fill and light red outline |
| `~/.config/hypr/input.lua` | `XCURSOR_THEME=Blood-Adwaita`, only if that file does not already set `XCURSOR_THEME` |

Terminal configs are only touched for terminals that are installed or already configured. At the end the script runs `omarchy theme refresh`, which regenerates the theme files without changing the current wallpaper.

To undo all of it and restore the saved originals:

```bash
~/.config/omarchy/themes/blood/extras/apply-blood-extras.sh --revert
```

`apply-blood-extras.sh --status` lists the files it manages. Use `--no-refresh` to skip the theme refresh.

Restart open terminals, editors, and GTK apps afterwards. Log out and back in if some apps keep the old mouse pointer.

### Red mouse pointer

Blood-Adwaita is the Adwaita pointer with a red `#dc1f3a` fill and a light red `#ff6b7f` outline, plus the original drop shadow. The apply script installs it. To try it without the script:

```bash
mkdir -p "$HOME/.local/share/icons"
cp -a "$HOME/.config/omarchy/themes/blood/extras/Blood-Adwaita" "$HOME/.local/share/icons/"
hyprctl setcursor Blood-Adwaita 24
```

### Browsers

Chromium and Chrome draw text selection and the text caret inside web pages themselves. They do not read `gtk.css`, and Omarchy's browser theme (`chromium.theme`) only sets the browser's frame color. In testing, page and form selection stayed the browser's default blue and the caret stayed the text color. A website can also set its own `::selection` colors. Making browser selection red would need a browser extension or custom CSS injected into pages, which this theme does not do. Firefox was not tested.

## Optional: red Starship prompt

To make the terminal prompt match the theme, first back up your Starship configuration:

```bash
cp ~/.config/starship.toml ~/.config/starship.toml.bak
```

Then edit `~/.config/starship.toml`, changing the cyan styles to red. Merge the following into the existing sections rather than duplicating section headers, and keep your other settings:

```toml
[character]
success_symbol = "[❯](bold #f23652)"
error_symbol = "[✗](bold #f23652)"

[directory]
style = "#f23652"
repo_root_style = "bold #f23652"

[git_branch]
style = "italic #f23652"

[git_status]
style = "#f23652"
```

Open a new terminal or run another command to see the change. This prompt configuration is independent of the Omarchy theme, so restore your backup if you switch themes and want the previous prompt back.

## Credits

- Visual design, palette, and astronaut animation inspired by [Blood](https://blood-lang.org/) by [Anomaly](https://github.com/anomalyco). The astronaut wallpaper was reimplemented from the MIT-licensed [Blood source code](https://github.com/anomalyco/blood).
- Original Adwaita cursors by the GNOME Project.
- [Omarchy](https://github.com/basecamp/omarchy), which provides the theming system.

This is an unofficial community theme.

## License

This repository is licensed under the [MIT License](LICENSE), except for the third-party material below:

- The astronaut wallpaper derivatives retain the original copyright and permission notice in [LICENSE-blood-astronaut](LICENSE-blood-astronaut).
- `extras/Blood-Adwaita/` is a modified version of the Adwaita cursors and remains available under **CC-BY-SA-3.0 or LGPL-3.0-only**. See [its license notice](extras/Blood-Adwaita/LICENSE). It is not covered by this repository's MIT license.
