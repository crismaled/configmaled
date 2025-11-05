#!/bin/bash

# Carpeta con tus fondos
WALLPAPER_DIR="$HOME/Imágenes/fondos"

# Elige uno al azar (que sea imagen)
WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" \) | shuf -n 1)

# Salir si no hay imágenes
[ -z "$WALLPAPER" ] && echo "No se encontró ninguna imagen en $WALLPAPER_DIR" && exit 1

# Matar swaybg anterior
pkill swaybg

# Lanzar nuevo fondo
swaybg -i "$WALLPAPER" -m fill &
