#!/bin/bash

ROFI_THEME="
window {
    location: northeast;
    anchor: northeast;
    x-offset: -10px;
    y-offset: 45px;
    width: 200px;
    border: 2px;
    border-radius: 16px;
    border-color: #f38ba8;
    background-color: #1e1e2e;
}
mainbox {
    background-color: transparent;
    children: [ listview ];
    padding: 8px;
}
listview {
    background-color: transparent;
    columns: 1;
    lines: 4;
    fixed-height: true;
    scrollbar: false;
}
element {
    background-color: transparent;
    text-color: #cdd6f4;
    border-radius: 8px;
    padding: 10px 12px;
    font: 'MesloLGS Nerd Font 11';
}
element selected {
    background-color: #313244;
    text-color: #f38ba8;
}
"

SHUTDOWN="  Shutdown"
REBOOT="  Reboot"
LOCK="  Lock"
LOGOUT="󰈆  Logout"

CHOICE=$(echo -e "$SHUTDOWN\n$REBOOT\n$LOCK\n$LOGOUT" | rofi -dmenu -p "Power" -theme-str "$ROFI_THEME")

case "$CHOICE" in
    "$SHUTDOWN") systemctl poweroff ;;
    "$REBOOT") systemctl reboot ;;
    "$LOCK") if command -v hyprlock &> /dev/null; then hyprlock; else swaylock; fi ;;
    "$LOGOUT") hyprctl dispatch exit ;;
esac
