#!/bin/bash

# Verifica se já existe uma janela com o título 'tty-clock-widget'
if hyprctl clients | grep -q "initialTitle: tty-clock-widget"; then
  # Se existir, fecha a janela
  hyprctl dispatch closewindow title:tty-clock-widget
else
  # Se não existir, abre uma nova
  kitty --title tty-clock-widget tty-clock -scB -C 2
fi
