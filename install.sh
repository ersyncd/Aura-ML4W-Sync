#!/usr/bin/env bash

# 1) Set target bin directory and ensure it exists
BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR"

echo "--- Starting Aura-ML4W Sync Installation ---"

# 2) Check required dependencies
for cmd in asusctl magick swww inotifywait; do
    if ! command -v $cmd &> /dev/null; then
        echo "Error: $cmd is not installed. Please install it via pacman."
        exit 1
    fi
done

# 3) Copy scripts into the bin directory and make them executable
cp aura-sync.sh "$BIN_DIR/aura-sync"
cp aura-watcher.sh "$BIN_DIR/aura-watcher"
chmod +x "$BIN_DIR/aura-sync"
chmod +x "$BIN_DIR/aura-watcher"

# 4) Register the watcher in Hyprland autostart
AUTOSTART_CONF="$HOME/.config/hypr/conf/autostart.conf"

if [[ -f "$AUTOSTART_CONF" ]]; then
    if ! grep -q "aura-watcher.sh" "$AUTOSTART_CONF"; then
        # 4a) Append autostart entries
        echo "" >> "$AUTOSTART_CONF"
        echo "# Aura RGB Sync for ASUS TUF" >> "$AUTOSTART_CONF"
        echo "exec-once = $BIN_DIR/aura-watcher.sh" >> "$AUTOSTART_CONF"
        echo "-> Successfully added to $AUTOSTART_CONF"
    else
        # 4b) Skip if already present
        echo "-> Autostart is already registered, skipping this step."
    fi
else
    # 4c) Warn if config is missing
    echo "Warning: ML4W autostart file not found. You need to manually add 'exec-once = $BIN_DIR/aura-watcher.sh' to your Hyprland config."
fi

echo "--- Installation Complete! ---"
echo "Please log out and back in, or run '$BIN_DIR/aura-watcher.sh &' to start."