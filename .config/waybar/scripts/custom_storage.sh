#!/bin/bash

mount_point="/"
read -r fs size used avail perc <<< $(df -h "$mount_point" | awk 'NR==2 {print $1, $2, $3, $4, $5}')
usage=${perc%\%}

icons=( 󰪞 󰪟 󰪠 󰪡 󰪢 󰪣 󰪤 󰪥)
colors=('#4CAF50' '#8BC34A' '#CDDC39' '#FFEB3B' '#FFC107' '#FF9800' '#F44336' '#D32F2F')

index=$((usage * ${#icons[@]} / 100))
(( index >= ${#icons[@]} )) && index=$((${#icons[@]} - 1))

icon="${icons[$index]}"
color="${colors[$index]}"
tooltip="Filesystem: $fs\\nMount: $mount_point\\nUsed: $used / $size\\nAvailable: $avail\\nUsage: $perc"

# Imprimir JSON crudo, sin comas mal puestas ni espacios
printf '{"text":"<span color='\''%s'\''>%s</span>","tooltip":"%s"}\n' "$color" "$icon" "$tooltip"
