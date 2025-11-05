#!/bin/bash
# Carpeta con tus fondos
WALLPAPER_DIR="$HOME/Imágenes/fondos"

# Elige uno al azar (que sea imagen) - agregando más formatos
WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | shuf -n 1)

# Salir si no hay imágenes
[ -z "$WALLPAPER" ] && echo "No se encontró ninguna imagen en $WALLPAPER_DIR" && exit 1

# Matar swaybg anterior
pkill swaybg 2>/dev/null

# Lanzar nuevo fondo
swaybg -i "$WALLPAPER" -m fill &

# Opcional: mostrar qué fondo se aplicó
echo "Fondo aplicado: $(basename "$WALLPAPER")"
