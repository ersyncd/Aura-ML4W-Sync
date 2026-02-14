# Aura-ML4W Sync ✨

Sync ASUS Aura lighting with your current wallpaper color on Hyprland (ML4W setup). 🌈

## Features ✅

- Automatically picks a dominant color from the current wallpaper
- Applies the color to ASUS Aura devices using `asusctl`
- Watches for wallpaper updates and syncs on change
- Simple install/uninstall scripts

## Requirements 🧰

- `asusctl`
- `swww`
- `magick` (ImageMagick)
- `inotifywait` (inotify-tools)

## Installation 🛠️

Run the installer from the project root:

```
./install.sh
```

This will:

- Create `~/.local/bin` if needed
- Install the scripts into `~/.local/bin`
- Register the watcher in Hyprland autostart (ML4W)

## Usage ▶️

- **Sync once:**

```
aura-sync
```

- **Run watcher (background):**

```
aura-watcher &
```

After installation, you can log out and back in to auto-start the watcher.

## Uninstall 🧹

Run the uninstaller from the project root:

```
./uninstall.sh
```

This removes installed scripts, cleans Hyprland autostart entries, and stops the watcher.

## Project Files 📁

- `aura-sync.sh` — reads the wallpaper and applies the color
- `aura-watcher.sh` — monitors wallpaper changes and triggers sync
- `install.sh` — installs and registers autostart
- `uninstall.sh` — removes everything

## Notes 📝

- ML4W autostart file path used:
  - `~/.config/hypr/conf/autostart.conf`
- If your Hyprland autostart location differs, update it in `install.sh` and `uninstall.sh`.

## Troubleshooting 🧩

- **No color change:** ensure `asusctl` works and your device supports Aura effects.
- **Watcher not running:** start it manually with `aura-watcher &` and check permissions.
- **Missing dependencies:** install the required packages listed above.

## 🤝 Contributing
Feel free to open issues or pull requests if you want to add support for other ASUS models or improve the color extraction algorithm!

---
Developed with ☕ by [ersyncd](https://github.com/ersyncd)