#!/bin/bash

# Konfigurasi Tema Modern Rofi untuk Menu Kecerahan
ROFI_THEME="
window {
    location: northeast;
    anchor: northeast;
    x-offset: -125px;
    y-offset: 45px;
    width: 180px;
    border: 2px;
    border-radius: 16px;
    border-color: #f9e2af;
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
    lines: 2;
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
    text-color: #f9e2af;
}
"

# Opsi Menu dengan ikon yang bersih dan pendek
BRIGHT_UP="     +5%   "
BRIGHT_DOWN="     -5%   "

# Lempar opsi ke Rofi
CHOICE=$(echo -e "$BRIGHT_UP\n$BRIGHT_DOWN" | rofi -dmenu -p "Brightness" -theme-str "$ROFI_THEME")

# Eksekusi perintah kecerahan sistem
case "$CHOICE" in
    "$BRIGHT_UP")
        brightnessctl set +5%
        ;;
    "$BRIGHT_DOWN")
        brightnessctl set 5%-
        ;;
esac
