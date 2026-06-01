#!/bin/bash

# Konfigurasi Tema Modern Rofi (Langsung di dalam skrip)
ROFI_THEME="
window {
    location: northeast;
    anchor: northeast;
    x-offset: -130px;
    y-offset: 45px;
    width: 380px;
    border: 2px;
    border-radius: 16px;
    border-color: #89b4fa;
    background-color: #1e1e2e;
}
mainbox {
    background-color: transparent;
    children: [ inputbar, listview ];
    padding: 10px;
}
inputbar {
    background-color: #313244;
    border-radius: 10px;
    padding: 8px 12px;
    margin: 0px 0px 10px 0px;
    children: [ prompt, entry ];
}
prompt {
    background-color: transparent;
    text-color: #a6e3a1;
    font: 'MesloLGS Nerd Font Bold 11';
}
entry {
    background-color: transparent;
    text-color: #cdd6f4;
    font: 'MesloLGS Nerd Font 11';
    placeholder: ' Cari Wi-Fi...';
    placeholder-color: #585b70;
}
listview {
    background-color: transparent;
    columns: 1;
    lines: 8;
    fixed-height: true;
    scrollbar: false;
}
element {
    background-color: transparent;
    text-color: #cdd6f4;
    border-radius: 8px;
    padding: 8px 10px;
    font: 'MesloLGS Nerd Font 11';
}
element selected {
    background-color: #313244;
    text-color: #89b4fa;
}
"

# Tambahkan opsi "Keluar Menu" di baris paling atas daftar Wi-Fi
LIST_OPTIONS=$(echo -e "󰜺 Keluar Menu\n$(nmcli -fields SSID device wifi list | sed 's/^IN-USE\s\+//' | grep -v '^--' | uniq)")

# Jalankan Rofi
CHOSEN=$(echo "$LIST_OPTIONS" | rofi -dmenu -p "󰖩" -theme-str "$ROFI_THEME")

# Proses pilihan user
if [ "$CHOSEN" = "󰜺 Keluar Menu" ] || [ -z "$CHOSEN" ]; then
    exit 0
else
    SAVED_CONNECTION=$(nmcli connection show | grep "$CHOSEN")
    if [ -z "$SAVED_CONNECTION" ]; then
        PASSWORD=$(rofi -dmenu -p "󰷦 Password" -password -theme-str "$ROFI_THEME")
        nmcli device wifi connect "$CHOSEN" password "$PASSWORD"
    else
        nmcli device wifi connect "$CHOSEN"
    fi
fi
