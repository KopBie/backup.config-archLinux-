#!/bin/bash

   # Konfigurasi Tema Modern Rofi untuk Menu Volume
   ROFI_THEME="
   window {
       location: northeast;
       anchor: northeast;
       x-offset: -70px;
       y-offset: 45px;
       width: 200px;
       border: 2px;
       border-radius: 16px;
       border-color: #89b4fa;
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
       lines: 3;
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
       text-color: #89b4fa;
   }
   "

   # Opsi di dalam menu
   VOL_UP="  Volume +5%"
   VOL_DOWN="  Volume -5%"
   TOGGLE_MUTE="  Mute / Unmute"

   # Lempar opsi ke Rofi
   CHOICE=$(echo -e "$VOL_UP\n$VOL_DOWN\n$TOGGLE_MUTE" | rofi -dmenu -p "Volume" -theme-str "$ROFI_THEME")

   # Eksekusi perintah audio sistem
   case "$CHOICE" in
       "$VOL_UP")
           wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
           ;;
       "$VOL_DOWN")
           wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
           ;;
       "$TOGGLE_MUTE")
           wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
           ;;
   esac
