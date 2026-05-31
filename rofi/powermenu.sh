#!/bin/bash

shutdown="󰐥 Shutdown"
reboot="󰜉 Reboot"
sleep="󰤄 Sleep"
logout="󰍃 Logout"
cancel="󰜺 Cancel"

chosen=$(echo -e "$shutdown\n$reboot\n$sleep\n$logout\n$cancel" | rofi -dmenu \
    -p "Power" \
    -theme ~/.config/rofi/neon.rasi \
    -theme-str 'window {width: 250px;}')

case "$chosen" in
    "$shutdown") systemctl poweroff ;;
    "$reboot") systemctl reboot ;;
    "$sleep") systemctl suspend ;;
    "$logout") i3-msg exit ;;
    "$cancel") exit ;;
esac
