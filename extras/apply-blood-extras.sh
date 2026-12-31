#!/usr/bin/env bash
# Blood theme extras for Omarchy: red text selection and thin red text carets
# beyond what colors.toml controls, plus the red Blood-Adwaita mouse pointer.
#
#   apply-blood-extras.sh               install / update the extras (idempotent)
#   apply-blood-extras.sh --revert      undo everything this script changed
#   apply-blood-extras.sh --status      show what is installed
#
# Option: --no-refresh   don't run `omarchy theme refresh` at the end
#
# Runs as your user, never uses sudo, and only touches files under $HOME.
# Each file's original state is backed up once, before the first change, to
# ~/.local/state/blood-extras/.
set -euo pipefail

EXTRAS_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
STATE="$HOME/.local/state/blood-extras"
BACKUP="$STATE/backup"
MANIFEST="$STATE/manifest"
BEGIN_MARK=">>> blood-extras >>>"
END_MARK="<<< blood-extras <<<"
CURSOR_NAME="Blood-Adwaita"
CURSOR_SIZE=24

REFRESH=1
MODE=apply
for arg in "$@"; do
  case "$arg" in
    --revert) MODE=revert ;;
    --status) MODE=status ;;
    --no-refresh) REFRESH=0 ;;
    -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

if [[ -z ${HOME:-} || $HOME == / ]]; then echo "HOME is not set" >&2; exit 1; fi
if [[ $EUID -eq 0 ]]; then echo "Run this as your normal user, not root." >&2; exit 1; fi

log() { printf '%s\n' "$*"; }
rel() { printf '%s' "${1#"$HOME"/}"; }

# Remember a file's original state once, before the first change.
record_original() {
  local f="$1" r; r=$(rel "$f")
  mkdir -p "$BACKUP"
  touch "$MANIFEST"
  if grep -qxF -- "$r" "$MANIFEST" || grep -qxF -- "!$r" "$MANIFEST"; then return 0; fi
  if [[ -e $f || -L $f ]]; then
    mkdir -p "$BACKUP/$(dirname -- "$r")"
    cp -a -- "$f" "$BACKUP/$r"
    printf '%s\n' "$r" >> "$MANIFEST"
  else
    printf '%s\n' "!$r" >> "$MANIFEST"   # did not exist before
  fi
}

strip_block() { # remove a block added earlier (plus one blank line before it)
  local f="$1"
  [[ -f $f ]] || return 0
  grep -qF -- "$BEGIN_MARK" "$f" || return 0
  awk -v b="$BEGIN_MARK" -v e="$END_MARK" '
    index($0, b) { inblock = 1; if (n > 0 && buf[n] == "") n--; next }
    inblock { if (index($0, e)) inblock = 0; next }
    { buf[++n] = $0 }
    END { for (i = 1; i <= n; i++) print buf[i] }
  ' "$f" > "$f.blood-tmp"
  cat -- "$f.blood-tmp" > "$f"   # write in place: keeps inode and symlinks
  rm -f -- "$f.blood-tmp"
}

append_block() { # append_block FILE COMMENT_PREFIX < block body
  local f="$1" c="$2"
  mkdir -p -- "$(dirname -- "$f")"
  record_original "$f"
  [[ -e $f ]] || : > "$f"
  strip_block "$f"
  # A file without a trailing newline gets one, so the block starts on its own line.
  if [[ -s $f && -n $(tail -c1 -- "$f") ]]; then printf '\n' >> "$f"; fi
  {
    [[ -s $f ]] && printf '\n'
    local close=""; [[ $c == "/*" ]] && close=" */"
    printf '%s %s (managed by Blood extras/apply-blood-extras.sh)%s\n' "$c" "$BEGIN_MARK" "$close"
    cat
    printf '%s %s%s\n' "$c" "$END_MARK" "$close"
  } >> "$f"
}

install_file() { # install_file SRC DEST
  local src="$1" dst="$2"
  mkdir -p -- "$(dirname -- "$dst")"
  record_original "$dst"
  cp -- "$src" "$dst"
}

refresh_theme() {
  (( REFRESH )) || return 0
  if command -v omarchy-theme-refresh >/dev/null 2>&1; then
    log "Regenerating theme configs with 'omarchy theme refresh' (keeps the current wallpaper)"
    omarchy theme refresh || log "warning: 'omarchy theme refresh' failed; run it yourself later"
  else
    log "omarchy not found here; run 'omarchy theme refresh' on the Omarchy machine"
  fi
}

apply() {
  mkdir -p "$STATE"

  # 1. GTK 3 / GTK 4 apps: red selection, red caret.
  local gtk
  for gtk in "$HOME/.config/gtk-3.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"; do
    append_block "$gtk" "/*" < "$EXTRAS_DIR/gtk.css"
  done
  log "GTK 3/4: red selection and caret rules added to ~/.config/gtk-{3,4}.0/gtk.css"

  # 2. Terminals: red beam caret. Selection comes from colors.toml.
  #    Settings in the user config win over the theme file each config includes.
  if [[ -e $HOME/.config/alacritty/alacritty.toml ]] || command -v alacritty >/dev/null 2>&1; then
    append_block "$HOME/.config/alacritty/alacritty.toml" "#" <<'EOF'
[cursor]
style = { shape = "Beam", blinking = "Off" }
thickness = 0.10

[colors.cursor]
cursor = "#dc1f3a"
text = "CellBackground"

[colors.vi_mode_cursor]
cursor = "#dc1f3a"
text = "CellBackground"
EOF
    log "Alacritty: thin red beam caret"
  fi
  if [[ -e $HOME/.config/foot/foot.ini ]] || command -v foot >/dev/null 2>&1; then
    append_block "$HOME/.config/foot/foot.ini" "#" <<'EOF'
[cursor]
style=beam
beam-thickness=1px

[colors-dark]
cursor=0a0a0a dc1f3a
EOF
    log "Foot: thin red beam caret"
  fi
  if [[ -e $HOME/.config/kitty/kitty.conf ]] || command -v kitty >/dev/null 2>&1; then
    append_block "$HOME/.config/kitty/kitty.conf" "#" <<'EOF'
cursor #dc1f3a
cursor_text_color #0a0a0a
cursor_shape beam
cursor_beam_thickness 1.0
EOF
    log "Kitty: thin red beam caret"
  fi
  if [[ -e $HOME/.config/ghostty/config ]] || command -v ghostty >/dev/null 2>&1; then
    append_block "$HOME/.config/ghostty/config" "#" <<'EOF'
cursor-color = #dc1f3a
cursor-style = bar
adjust-cursor-thickness = -1
EOF
    log "Ghostty: thin red bar caret"
  fi

  # 3. Neovim: thin red caret, red Visual selection.
  install_file "$EXTRAS_DIR/nvim/blood-extras.lua" "$HOME/.config/nvim/after/plugin/blood-extras.lua"
  log "Neovim: ~/.config/nvim/after/plugin/blood-extras.lua"

  # Git diffs: a separate include file, appended so it overrides earlier settings.
  install_file "$EXTRAS_DIR/gitconfig" "$HOME/.config/git/blood-extras.gitconfig"
  # Full-line, syntax-colored git diff, unless the user already chose a pager.
  if command -v python3 >/dev/null 2>&1 && command -v git >/dev/null 2>&1; then
    install_file "$EXTRAS_DIR/blood-diff-pager.py" "$HOME/.config/git/blood-diff-pager.py"
    local pager_value="" pager_found=0 cfg key value
    for cfg in "$HOME/.config/git/config" "$HOME/.gitconfig"; do
      [[ -f $cfg ]] || continue
      for key in core.pager pager.diff; do
        value=$(git config --file "$cfg" --get "$key" 2>/dev/null || true)
        if [[ -n $value && $value != *blood-diff-pager.py* ]]; then
          pager_found=1; pager_value=$value
        fi
      done
    done
    if (( pager_found )); then
      log "Git: keeping your existing pager ($pager_value); using color.diff settings"
    else
      local pager_cmd
      pager_cmd=$(python3 -c 'import shlex,sys; print("python3 " + shlex.quote(sys.argv[1]))' "$HOME/.config/git/blood-diff-pager.py")
      git config --file "$HOME/.config/git/blood-extras.gitconfig" pager.diff "$pager_cmd"
    fi
  fi
  append_block "$HOME/.gitconfig" "#" <<'EOF'
[include]
    path = ~/.config/git/blood-extras.gitconfig
EOF
  log "Git: diff colors in ~/.config/git/blood-extras.gitconfig (included from ~/.gitconfig)"

  # 4. Mouse pointer: Blood-Adwaita (burgundy fill, red outline).
  local icons="$HOME/.local/share/icons"
  mkdir -p "$icons"
  record_original "$icons/$CURSOR_NAME"
  rm -rf -- "${icons:?}/$CURSOR_NAME"
  cp -a -- "$EXTRAS_DIR/$CURSOR_NAME" "$icons/$CURSOR_NAME"
  mkdir -p "$HOME/.icons"
  if [[ ! -e $HOME/.icons/$CURSOR_NAME && ! -L $HOME/.icons/$CURSOR_NAME ]]; then
    record_original "$HOME/.icons/$CURSOR_NAME"
    ln -s -- "$icons/$CURSOR_NAME" "$HOME/.icons/$CURSOR_NAME"
  fi
  local input="$HOME/.config/hypr/input.lua"
  if [[ -f $input ]] && grep -qE '^[[:space:]]*hl\.env\(\s*"XCURSOR_THEME"' "$input"; then
    if ! grep -qE "^[[:space:]]*hl\.env\(\s*\"XCURSOR_THEME\"\s*,\s*\"$CURSOR_NAME\"" "$input"; then
      log "note: $input already sets XCURSOR_THEME to something else; not changed"
    fi
  else
    append_block "$input" "--" <<EOF
hl.env("XCURSOR_THEME", "$CURSOR_NAME")
hl.env("XCURSOR_SIZE", "$CURSOR_SIZE")
EOF
  fi
  if command -v hyprctl >/dev/null 2>&1 && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
    hyprctl setcursor "$CURSOR_NAME" "$CURSOR_SIZE" >/dev/null || true
  fi
  if command -v gsettings >/dev/null 2>&1 && [[ -n ${DBUS_SESSION_BUS_ADDRESS:-} ]]; then
    record_original "$STATE/gsettings-cursor"
    if [[ ! -f $BACKUP/gsettings-cursor ]]; then
      {
        gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null || echo "'Adwaita'"
        gsettings get org.gnome.desktop.interface cursor-size 2>/dev/null || echo "24"
      } > "$BACKUP/gsettings-cursor"
    fi
    gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_NAME" 2>/dev/null || true
    gsettings set org.gnome.desktop.interface cursor-size "$CURSOR_SIZE" 2>/dev/null || true
  fi
  log "Mouse pointer: $CURSOR_NAME installed in $icons"

  # Live System Clock wallpaper: autostart the separate Quickshell overlay.
  # It only draws while backgrounds/3-blood-clock.png is the current wallpaper.
  local autostart="$HOME/.config/hypr/autostart.lua"
  if [[ -d $EXTRAS_DIR/blood-clock ]]; then
    if [[ -f $autostart ]] && grep -qF -- "blood-clock/blood-clock.sh" "$autostart" && ! grep -qF -- "$BEGIN_MARK" "$autostart"; then
      : # already started from autostart.lua outside a managed block
    else
      append_block "$autostart" "--" <<'EOF'
-- Blood theme: live System Clock wallpaper overlay.
o.launch_on_start("bash $HOME/.config/omarchy/themes/blood/extras/blood-clock/blood-clock.sh start")
EOF
    fi
    chmod +x "$EXTRAS_DIR/blood-clock/blood-clock.sh" 2>/dev/null || true
    if [[ -n ${WAYLAND_DISPLAY:-} ]]; then
      bash "$EXTRAS_DIR/blood-clock/blood-clock.sh" start >/dev/null 2>&1 || true
    fi
    log "Live System Clock: autostart added to ~/.config/hypr/autostart.lua"
  fi

  refresh_theme
  log "Done. Restart open terminals, GTK apps and browsers to see every change."
}

revert() {
  if [[ ! -f $MANIFEST ]]; then log "Nothing to revert: $MANIFEST not found"; return 0; fi
  local line r f
  while IFS= read -r line; do
    [[ -n $line ]] || continue
    if [[ $line == !* ]]; then
      r=${line#!}; f="$HOME/$r"
      case "$r" in
        .config/hypr/input.lua|.config/gtk-*|.config/alacritty/*|.config/foot/*|.config/kitty/*|.config/ghostty/*|.gitconfig)
        strip_block "$f"
        [[ -f $f && ! -s $f ]] && rm -f -- "$f"
        ;;
        *)
        rm -rf -- "$f"
        ;;
      esac
    else
      r=$line; f="$HOME/$r"
      [[ $r == .local/state/blood-extras/gsettings-cursor ]] && continue
      rm -rf -- "$f"
      mkdir -p -- "$(dirname -- "$f")"
      cp -a -- "$BACKUP/$r" "$f"
    fi
  done < "$MANIFEST"
  if [[ -f $BACKUP/gsettings-cursor ]] && command -v gsettings >/dev/null 2>&1 && [[ -n ${DBUS_SESSION_BUS_ADDRESS:-} ]]; then
    local theme size
    theme=$(sed -n 1p "$BACKUP/gsettings-cursor" | tr -d "'")
    size=$(sed -n 2p "$BACKUP/gsettings-cursor")
    gsettings set org.gnome.desktop.interface cursor-theme "$theme" 2>/dev/null || true
    gsettings set org.gnome.desktop.interface cursor-size "$size" 2>/dev/null || true
  fi
  if command -v hyprctl >/dev/null 2>&1 && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
    hyprctl setcursor Adwaita "$CURSOR_SIZE" >/dev/null || true
  fi
  # Live System Clock overlay: stop it and drop its autostart line.
  if [[ -x $EXTRAS_DIR/blood-clock/blood-clock.sh ]]; then
    bash "$EXTRAS_DIR/blood-clock/blood-clock.sh" stop >/dev/null 2>&1 || true
  fi
  local autostart="$HOME/.config/hypr/autostart.lua"
  if [[ -f $autostart ]] && grep -qF -- "blood-clock/blood-clock.sh" "$autostart"; then
    strip_block "$autostart"
    awk '/^-- Blood theme: live System Clock wallpaper overlay/ {skip=1; next} skip && /blood-clock\/blood-clock\.sh/ {skip=0; next} {skip=0; print}' "$autostart" > "$autostart.blood-tmp"
    cat -- "$autostart.blood-tmp" > "$autostart"
    rm -f -- "$autostart.blood-tmp"
  fi
  mv -- "$STATE" "$STATE.reverted-$(date +%Y%m%d%H%M%S)"
  refresh_theme
  log "Reverted. Backups of the state kept next to $STATE. Restart open apps."
}

status() {
  if [[ -f $MANIFEST ]]; then
    log "Blood extras state: $STATE"
    sed 's/^/  /' "$MANIFEST"
  else
    log "Blood extras are not installed (no $MANIFEST)"
  fi
  local f
  for f in "$HOME/.config/gtk-3.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css" \
           "$HOME/.config/alacritty/alacritty.toml" "$HOME/.config/foot/foot.ini" \
           "$HOME/.config/kitty/kitty.conf" "$HOME/.config/ghostty/config" \
           "$HOME/.config/hypr/input.lua" "$HOME/.gitconfig"; do
    [[ -f $f ]] && grep -qF -- "$BEGIN_MARK" "$f" && log "  block present: $f"
  done
}

case "$MODE" in
  apply) apply ;;
  revert) revert ;;
  status) status ;;
esac
