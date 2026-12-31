#!/bin/bash
# Use Omarchy's built-in wallpaper engine (OWE), which is already installed.
set -euo pipefail
T="$HOME/.config/omarchy/themes/blood"
C="$HOME/.local/state/omarchy/current/theme/backgrounds"
action=start
if [[ $# -gt 0 ]]; then action="$1"; fi
case "$action" in
  start) name=3-blood-astronaut.mp4 ;;
  static) name=3-blood-astronaut.png ;;
  stop) name=2-blood-wordmark.png ;;
  *) echo "Usage: $0 [start|static|stop]" >&2; exit 1 ;;
esac
if [[ $(cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null) != blood ]]; then
  echo "Apply the blood theme first: omarchy theme set blood" >&2
  exit 1
fi
mkdir -p "$C"
cp "$T/backgrounds/$name" "$C/$name"
owe resume >/dev/null 2>&1 || true
omarchy-theme-bg-set "$C/$name"
