#!/usr/bin/env bash

# Opsi menu berbentuk teks ikon
wifi="󰖩  Wi-Fi"
bluetooth="󰂯  Bluetooth"
airplane="󰀝  Airplane"
night="󰖔  Night Light"
dark="󰖭  Dark Style"
power="󰐥  Power"

options="$wifi\n$bluetooth\n$airplane\n$night\n$dark\n$power"

chosen=$(echo -e "$options" | rofi -dmenu -theme ~/.config/rofi/widgets/control.rasi -p "Quick Settings")

case $chosen in
    $wifi)
        nmcli radio wifi toggle
        ;;
    $bluetooth)
        rfkill toggle bluetooth
        ;;
    $airplane)
        rfkill toggle all
        ;;
    $power)
        systemctl poweroff
        ;;
esac
