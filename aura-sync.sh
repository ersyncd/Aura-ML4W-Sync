#!/usr/bin/env bash

# 1) Resolve the current wallpaper path
WALLPAPER_PATH=$(swww query | grep -oP 'image: \K.*')

# 2) Extract dominant color and apply it to Aura
if [[ -f "$WALLPAPER_PATH" ]]; then
    COLOR=$(magick "$WALLPAPER_PATH" -resize 1x1 txt:- | tail -n1 | awk '{print $3}' | tr -d '#')
    [[ -n "$COLOR" ]] && asusctl aura effect static -c "$COLOR"
fi