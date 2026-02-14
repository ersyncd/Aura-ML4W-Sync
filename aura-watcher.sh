#!/usr/bin/env bash

# 1) Define the wallpaper output directory
WATCH_DIR="$HOME/.cache/ml4w/hyprland-dotfiles/wallpaper-generated"
mkdir -p "$WATCH_DIR"

# 2) Watch for changes and trigger the sync script
while true; do
    inotifywait -e modify,create,moved_to "$WATCH_DIR" >/dev/null 2>&1
    sleep 0.5
    bash "$HOME/.local/bin/aura-sync.sh"
done