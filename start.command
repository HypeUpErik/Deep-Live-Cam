#!/bin/zsh
# Launch Deep-Live-Cam with Apple Silicon (CoreML) acceleration.
# Restores the last face/camera and starts Live automatically; output is published over Syphon as "Deep-Live-Cam".
cd "$(dirname "$0")"
# Apps launched from Finder/Stream Deck do not get the shell PATH; ffmpeg lives in Homebrew.
export PATH="/opt/homebrew/bin:$PATH"
export DLC_AUTO_LIVE=1
export PYTHONUNBUFFERED=1
exec venv/bin/python run.py --execution-provider coreml --live-resizable "$@"
