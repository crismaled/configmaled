#!/bin/bash

STYLE_DIR="$HOME/.config/waybar"

# Archivos
CURRENT_STYLE="$STYLE_DIR/style.css"
CURRENT_CONFIG="$STYLE_DIR/config"
DARK_STYLE="$STYLE_DIR/style-dark.css"
LIGHT_STYLE="$STYLE_DIR/style-light.css"
DARK_CONFIG="$STYLE_DIR/config-dark"
LIGHT_CONFIG="$STYLE_DIR/config-light"

# Verificamos cuál está activo
if [ "$(readlink $CURRENT_STYLE)" = "$DARK_STYLE" ]; then
    ln -sf "$LIGHT_STYLE" "$CURRENT_STYLE"
    ln -sf "$LIGHT_CONFIG" "$CURRENT_CONFIG"
else
    ln -sf "$DARK_STYLE" "$CURRENT_STYLE"
    ln -sf "$DARK_CONFIG" "$CURRENT_CONFIG"
fi

# Reiniciar Waybar
#killall -SIGUSR2 waybar
killall waybar && waybar
