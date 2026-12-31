# Blood for Omarchy

A dark, minimalist [Omarchy](https://omarchy.org/) theme inspired by the [Blood programming language](https://blood-lang.org/). It combines near-black surfaces and deep wine-red wallpapers with crimson accents, and includes an animated astronaut wallpaper.

Built for **Omarchy 4.6.1**. Omarchy generates the configurations for your terminal, window borders, bar, menus, notifications, editors, and other apps from a single file, [`colors.toml`](colors.toml).

![Blood theme preview](preview.png)

![Blood wallpapers: wordmark and astronaut](screenshots/wallpapers.png)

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
| selection_foreground | `#0a0a0a` |
| red | `#dc1f3a` |
| bright_red | `#ff4258` |
| orange | `#ff4258` |
| yellow | `#d1bc8c` |
| bright_yellow | `#d1bc8c` |
| green | `#d1bc8c` |
| bright_green | `#d1bc8c` |
| cyan | `#a8a195` |
| bright_cyan | `#aaaaaa` |
| blue | `#ffffff` |
| bright_blue | `#e2e2e2` |
| magenta | `#ff4258` |
| bright_magenta | `#dc1f3a` |
| brown | `#a8a195` |

Wallpaper glow: `#1c070b`, fading into the dark background. Active window borders use a gradient from `#dc1f3a` to `#f23652`; inactive borders are `#262626` at about 67% opacity.

### Code colors

The code colors are taken exactly from the default (non-kawaii) code samples on [blood-lang.org](https://blood-lang.org/). They use only red, white, gray and gold. The site's type color, `#a8a195`, is a warm gray.

| Site CSS | Hex | Used in the theme for |
|---|---|---|
| `.blood-sheet .tk-k` (`--bs-red`) | `#dc1f3a` | Keywords and booleans; ANSI red (1) and bright magenta (13); diff deletions |
| `.blood-sheet .tk-s`, `.tk-n` | `#d1bc8c` | Strings, numbers and constants; ANSI yellow (3, 11) and green (2, 10); diff additions and executables in `ls` |
| `.blood-sheet .tk-f`, `.tk-a` | `#ffffff` | Functions, attributes and macros; ANSI blue (4) and bright white (15); directories in `ls` |
| `.blood-sheet .tk-t` | `#a8a195` | Types; ANSI cyan (6) |
| `.blood-sheet .tk-p`, `.tk-c` | `#686868` | Punctuation, operators and italic comments; ANSI bright black (8) |
| `.blood-sheet pre` | `#e2e2e2` | Plain code text, variables and fields; ANSI bright blue (12) |
| `.rd-page .rust-life` | `#ff4258` | Rust lifetimes; ANSI bright red (9) and magenta (5); diff headers |
| `.rd-page .source-note` | `#aaaaaa` | ANSI bright cyan (14) |
| `--bs-ground` | `#0a0a0a` | Background; ANSI black (0) |

ANSI white (7) is the theme's main foreground, `#f2f2f2`, from the site's `--bs-head-ink`. The site has only one gold, so the yellow and green terminal slots share it. Neovim, Helix, VS Code, Obsidian, Hermes and Pi use the exact token colors above; btop uses the same palette for its boxes, meters and graphs.

### Code diffs

Code diffs follow the code-change block on blood-lang.org. Green is used only for diffs here; the terminal's general ANSI green slot stays gold, so ordinary commands such as `ls` keep the main palette.

| Part of the diff | Site CSS | Color in the theme |
|---|---|---|
| Removed line background | `#store .ic-line[data-mark="-"]` | `#dc1f3a1f`, flattened to `#240d10` |
| Removed marker | `#store .ic-line[data-mark="-"] .ic-mark` | `#ff4258` |
| Removed text | `#store .ic-line[data-mark="-"] .source-row` | Normal code colors at 62% opacity |
| Added line background | `#store .ic-line[data-mark="+"]` | `#86b36a21`, flattened to `#1a2016` |
| Added marker | `#store .ic-line[data-mark="+"] .ic-mark` | `#9ccb7e` |
| Added and context text | Normal code tokens | Normal code colors |

The extras script installs Git's `color.diff` settings and a small Git diff pager, `extras/blood-diff-pager.py`, for `git diff`. If you already have a Git pager configured, the script keeps it and uses the `color.diff` colors only.

## Wallpapers

Cycle through the included wallpapers with `Super + Ctrl + Space` or `omarchy theme bg next`.

| Wallpaper | Description |
|---|---|
| `backgrounds/2-blood-wordmark.png` | 4K still with the blood drop and BLOOD wordmark |
| `backgrounds/3-blood-astronaut.mp4` | 1440p, 10-second looping astronaut animation |
| `backgrounds/3-blood-clock.png` | 4K still of the halftone clock from the site's "system clock" widget, at 10:09; the base for the live clock overlay |

### Animated astronaut

The animation plays through Omarchy's built-in wallpaper engine, `owe`, and pauses when an application is fullscreen. With the Blood theme active, run:

```bash
# Start the animated astronaut
~/.config/omarchy/themes/blood/animated-wallpaper.sh start

# Switch to the System Clock wallpaper
~/.config/omarchy/themes/blood/animated-wallpaper.sh static

# Stop the animation by switching to the wordmark wallpaper
~/.config/omarchy/themes/blood/animated-wallpaper.sh stop
```

### Live System Clock

While `3-blood-clock.png` is the current wallpaper, a small separate Quickshell instance draws the clock's hands at the real local time, with the second hand sweeping like on the site. It is `extras/blood-clock/shell.qml`, started by `extras/blood-clock/blood-clock.sh start`.

- It draws on the bottom layer, above the wallpaper and below normal windows, and takes no clicks.
- It checks the current wallpaper once a second and hides itself for any other wallpaper or theme. While hidden it uses no CPU.
- The face, hands and center pin are pre-rendered images from the same drawing code as the site, so only the hand rotations change each frame (about 30 fps).
- It starts at login through this line in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("bash $HOME/.config/omarchy/themes/blood/extras/blood-clock/blood-clock.sh start")
```

`extras/apply-blood-extras.sh` adds that line and starts the overlay; `extras/apply-blood-extras.sh --revert` stops it and removes the line.

To turn the live clock off without reverting the other extras:

```bash
~/.config/omarchy/themes/blood/extras/blood-clock/blood-clock.sh stop
```

and remove the `blood-clock` line from `~/.config/hypr/autostart.lua` so it does not start again at login. The wallpaper then shows the still clock at 10:09.

## Lock screen

`shell.lock.toml` sets the outline of the Quickshell session lock screen's password field to Blood red `#dc1f3a`, both when idle and active and after a wrong password. Password text and dots stay `#f2f2f2`.

The boot drive-unlock screen and the login screen (the ones with an eye inside the password field) are separate system screens. Their outline uses `splash_foreground`, falling back to `foreground`, which also colors the text and password dots. To change only the login screen's outline without changing its text, apply the optional patch as an administrator:

```bash
sudo patch --dry-run -d /usr/share/omarchy -p1 < ~/.config/omarchy/themes/blood/extras/login-border.patch
sudo patch -d /usr/share/omarchy -p1 < ~/.config/omarchy/themes/blood/extras/login-border.patch
```

Undo it with `sudo patch -R -d /usr/share/omarchy -p1 < ~/.config/omarchy/themes/blood/extras/login-border.patch`. An Omarchy update may overwrite this patch, and while applied it also affects other themes' login screens. The drive-unlock screen shown before the disk is unlocked is stored in the boot image and is not changed by this patch.

## Neovim

For security, themes installed from Git with `omarchy theme install` do not apply `neovim.lua` or other Lua files. No manual action is needed: Omarchy generates the Neovim colors from `colors.toml` using its aether.nvim template. To match each syntax token to blood-lang.org exactly, run the extras script below, which installs those syntax highlights as a user plugin.

## Selection and text caret

Selected text is highlighted in Blood red `#dc1f3a` with black `#0a0a0a` text (contrast 4.1:1). This comes from `selection` and `selection_foreground` in [`colors.toml`](colors.toml), so it applies to the terminals (Alacritty, Foot, Kitty, Ghostty), Neovim's Visual mode, Helix, VS Code, Obsidian, and btop's selected row.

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
| `~/.config/gtk-3.0/gtk.css`, `~/.config/gtk-4.0/gtk.css` | Red selection with black text, red text caret in GTK 3 and GTK 4 apps |
| `~/.config/foot/foot.ini` | Thin red beam caret (`style=beam`, `beam-thickness=1px`) |
| `~/.config/alacritty/alacritty.toml` | Thin red beam caret |
| `~/.config/kitty/kitty.conf` | Thin red beam caret |
| `~/.config/ghostty/config` | Thin red bar caret |
| `~/.config/nvim/after/plugin/blood-extras.lua` | Thin red bar caret (`guicursor` `ver25`), red Visual selection, exact blood-lang.org syntax colors |
| `~/.config/git/blood-extras.gitconfig`, `~/.config/git/blood-diff-pager.py`, `~/.gitconfig` | blood-lang.org colors for `git diff` |
| `~/.local/share/icons/Blood-Adwaita` | Mouse pointer with burgundy fill and red outline |
| `~/.config/hypr/input.lua` | `XCURSOR_THEME=Blood-Adwaita`, only if that file does not already set `XCURSOR_THEME` |

Terminal configs are only touched for terminals that are installed or already configured. At the end the script runs `omarchy theme refresh`, which regenerates the theme files without changing the current wallpaper.

To undo all of it and restore the saved originals:

```bash
~/.config/omarchy/themes/blood/extras/apply-blood-extras.sh --revert
```

`apply-blood-extras.sh --status` lists the files it manages. Use `--no-refresh` to skip the theme refresh.

Restart open terminals, editors, and GTK apps afterwards. Log out and back in if some apps keep the old mouse pointer.

### Red mouse pointer

Blood-Adwaita is the Adwaita pointer with a burgundy `#6b0f1e` fill and a red `#dc1f3a` outline, plus the original drop shadow. The apply script installs it. To try it without the script:

```bash
mkdir -p "$HOME/.local/share/icons"
cp -a "$HOME/.config/omarchy/themes/blood/extras/Blood-Adwaita" "$HOME/.local/share/icons/"
hyprctl setcursor Blood-Adwaita 24
```

### Browsers

Chromium and Chrome draw text selection and the text caret inside web pages themselves; they do not read `gtk.css`. The theme ships a tiny extension in `extras/chromium-blood/` that injects `::selection { background: #dc1f3a; color: #0a0a0a }` and a red `caret-color` into every page.

- Omarchy's Chromium: append `,$HOME/.config/omarchy/themes/blood/extras/chromium-blood` to the `--load-extension=` line in `~/.config/chromium-flags.conf`, then restart the browser.
- Google Chrome: open `chrome://extensions`, turn on Developer mode, click "Load unpacked" and pick that folder.

The browser's own UI (address bar, tabs, `chrome://` pages) can't be styled by an extension, and the caret width can't be changed.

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

- Visual design, palette, and astronaut animation inspired by [Blood](https://blood-lang.org/) by [Anomaly](https://github.com/anomalyco). The astronaut and System Clock wallpapers were reimplemented from the MIT-licensed [Blood source code](https://github.com/anomalyco/blood).
- Original Adwaita cursors by the GNOME Project.
- [Omarchy](https://github.com/basecamp/omarchy), which provides the theming system.

This is an unofficial community theme.

## License

This repository is licensed under the [MIT License](LICENSE), except for the third-party material below:

- The astronaut wallpaper derivatives retain the original copyright and permission notice in [LICENSE-blood-astronaut](LICENSE-blood-astronaut).
- `extras/Blood-Adwaita/` is a modified version of the Adwaita cursors and remains available under **CC-BY-SA-3.0 or LGPL-3.0-only**. See [its license notice](extras/Blood-Adwaita/LICENSE). It is not covered by this repository's MIT license.
