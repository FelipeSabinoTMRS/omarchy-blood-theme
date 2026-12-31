#!/usr/bin/env bash
# Start/stop the Blood live System Clock overlay (a separate Quickshell instance).
#   blood-clock.sh start    start it if it isn't running (used by hypr autostart)
#   blood-clock.sh stop     stop it
#   blood-clock.sh restart  stop, then start
#   blood-clock.sh status   show whether it is running
set -euo pipefail
DIR="$HOME/.config/omarchy/themes/blood/extras/blood-clock"
STATE="$HOME/.local/state/blood-extras"
LOG="$STATE/blood-clock.log"
mkdir -p "$STATE"

pids() { pgrep -u "$(id -u)" -f -- "quickshell -p $DIR" || true; }

start() {
  if [[ -n $(pids) ]]; then echo "blood-clock already running"; return 0; fi
  if [[ ! -f $DIR/shell.qml ]]; then echo "blood-clock: $DIR/shell.qml not found" >&2; return 1; fi
  # Wait for the Wayland socket if the session is still starting.
  for _ in $(seq 1 50); do
    [[ -n ${WAYLAND_DISPLAY:-} ]] && break
    sleep 0.2
  done
  cd "$DIR"
  setsid -f quickshell -p "$DIR" >>"$LOG" 2>&1 < /dev/null
  echo "blood-clock started"
}
stop() {
  local p; p=$(pids)
  if [[ -z $p ]]; then echo "blood-clock not running"; return 0; fi
  kill $p 2>/dev/null || true
  echo "blood-clock stopped"
}
case "${1:-start}" in
  start) start ;;
  stop) stop ;;
  restart) stop; sleep 0.5; start ;;
  status) p=$(pids); if [[ -n $p ]]; then echo "running: $p"; else echo "not running"; fi ;;
  *) echo "Usage: $0 [start|stop|restart|status]" >&2; exit 1 ;;
esac
