#!/bin/bash

# Ambil data volume dasar dari sistem
VOLUME_DATA=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)

# Cek apakah statusnya sedang Muted (Bisu)
if [[ "$VOLUME_DATA" == *"[MUTED]"* ]]; then
    echo "Muted "
else
    # Ambil angka desimal, ubah ke persenan bulat, dan tambahkan ikon speaker
    VAL=$(echo "$VOLUME_DATA" | awk '{print int($2*100)}')
    echo "${VAL}% "
fi
