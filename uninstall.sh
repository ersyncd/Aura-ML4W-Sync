#!/usr/bin/env bash

# 1) Define install and autostart paths
BIN_DIR="$HOME/.local/bin"
AUTOSTART_CONF="$HOME/.config/hypr/conf/autostart.conf"

echo "--- Removing Aura-ML4W Sync ---"

# 2) Remove installed script files
rm -f "$BIN_DIR/aura-sync.sh"
rm -f "$BIN_DIR/aura-watcher.sh"
echo "-> Script files removed."

# 3) Remove autostart entries
if [[ -f "$AUTOSTART_CONF" ]]; then
    sed -i '/aura-watcher.sh/d' "$AUTOSTART_CONF"
    sed -i '/# Aura RGB Sync for ASUS TUF/d' "$AUTOSTART_CONF"
    echo "-> Autostart cleaned from $AUTOSTART_CONF"
fi

# 4) Stop the watcher process
pkill -f aura-watcher.sh
echo "-> Process stopped."

echo "--- Uninstall Complete ---"