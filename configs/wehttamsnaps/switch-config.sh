#!/bin/bash

THEME=$1

CONFIG_DIR="$HOME/.config/hypr"
ML4W_CONFIGS="$HOME/ML4W/configs"

if [ -z "$THEME" ]; then
  echo "Usage: $0 <theme>"
  exit 1
fi

THEME_PATH="$ML4W_CONFIGS/$THEME"

if [ ! -d "$THEME_PATH" ]; then
  echo "Theme $THEME not found!"
  exit 1
fi

echo "Switching to $THEME theme..."

# Copy hyprland config
cp "$THEME_PATH/hyprland.conf" "$CONFIG_DIR/"

# Copy waybar config and style
mkdir -p "$CONFIG_DIR/waybar"
cp "$THEME_PATH/waybar/config" "$CONFIG_DIR/waybar/"
cp "$THEME_PATH/waybar/style.css" "$CONFIG_DIR/waybar/"

# Copy rofi config
mkdir -p "$CONFIG_DIR/rofi"
cp "$THEME_PATH/rofi/config.rasi" "$CONFIG_DIR/rofi/"

echo "Reloading Hyprland..."
hyprctl reload

echo "Done!"
