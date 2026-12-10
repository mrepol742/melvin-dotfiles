#!/usr/bin/env bash
# For disabling touchpad.
# Edit Touchpad_Device in ~/.config/hypr/configs/Laptops.lua according to your system
# use hyprctl devices to get your system touchpad device name

notif="$HOME/.config/swaync/images/ja.png"

export STATUS_FILE="$XDG_RUNTIME_DIR/touchpad.status"

# Read the device name from configs/Laptops.lua (local Touchpad_Device = "...")
TOUCHPAD_DEVICE=$(sed -n 's/^local Touchpad_Device *= *"\(.*\)".*/\1/p' "$HOME/.config/hypr/configs/Laptops.lua")

set_touchpad() {
    hyprctl eval "hl.device({ name = \"$TOUCHPAD_DEVICE\", enabled = $1 })" >/dev/null
}

enable_touchpad() {
    printf "true" >"$STATUS_FILE"
    notify-send -u low -i $notif  " Enabling" " touchpad"
    set_touchpad true
}

disable_touchpad() {
    printf "false" >"$STATUS_FILE"
    notify-send -u low -i $notif " Disabling" " touchpad"
    set_touchpad false
}

if ! [ -f "$STATUS_FILE" ]; then
  enable_touchpad
else
  if [ $(cat "$STATUS_FILE") = "true" ]; then
    disable_touchpad
  elif [ $(cat "$STATUS_FILE") = "false" ]; then
    enable_touchpad
  fi
fi
