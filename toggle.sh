#!/bin/zsh
# Start Deep-Live-Cam in the background, or stop it if it is already running (for a Stream Deck key).
DIR="${0:A:h}"
PATTERN="^venv/bin/python run\.py"
STAMP="$HOME/Library/Caches/deeplivecam-toggle.started"
TOGGLE_LOG="$HOME/Library/Logs/Deep-Live-Cam-toggle.log"
# A second press while the models load (~15 s) would otherwise kill the app before the stream appears.
GRACE_SECONDS=30

if pgrep -f "$PATTERN" >/dev/null; then
  started=$(cat "$STAMP" 2>/dev/null || echo 0)
  if (( $(date +%s) - started < GRACE_SECONDS )); then
    echo "$(date '+%F %T') press ignored (still starting)" >>"$TOGGLE_LOG"
    osascript -e 'display notification "Still starting, wait a few seconds…" with title "Deep-Live-Cam"'
    exit 0
  fi
  pkill -f "$PATTERN"
  echo "$(date '+%F %T') stop" >>"$TOGGLE_LOG"
  osascript -e 'display notification "Stream stopped" with title "Deep-Live-Cam"'
else
  date +%s >"$STAMP"
  echo "$(date '+%F %T') start" >>"$TOGGLE_LOG"
  nohup "$DIR/start.command" >"$HOME/Library/Logs/Deep-Live-Cam.log" 2>&1 &
  osascript -e 'display notification "Starting the stream…" with title "Deep-Live-Cam"'
fi
