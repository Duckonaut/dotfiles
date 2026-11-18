#!/bin/env bash

ln -s -f "$HOME/.config/eww/scripts/colors-normal.scss" "$HOME/.config/eww/eww-colors.scss"

monitor_count=$(hyprctl monitors -j | jq -r 'length')

HOSTNAME=${hostname} eww daemon

eww open bar0

if [ "$monitor_count" -gt 1 ]; then
    eww open bar1
fi
