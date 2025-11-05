#!/bin/bash

# Define tu salida principal (la que querés alternar)
output="HEADLESS-1"  # Cambiá por "eDP-1" si querés otro módulo similar

# Obtener bloque del output
block=$(swaymsg -t get_outputs | awk "/\"name\": \"$output\"/,/}/")

# Determinar estado
if echo "$block" | grep -q '"active": true'; then
    echo "󰍹"  # Icono monitor encendido
else
    echo "󰶐"  # Icono monitor apagado
fi

