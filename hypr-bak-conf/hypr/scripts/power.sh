#!/bin/bash
#  ____
# |  _ \ _____      _____ _ __
# | |_) / _ \ \ /\ / / _ \ '__|
# |  __/ (_) \ V  V /  __/ |
# |_|   \___/ \_/\_/ \___|_|
#
# Script de energia corrigido e otimizado por Gemini

# Usa uma estrutura 'case' para mais eficiência e clareza
case "$1" in
exit)
  # CORREÇÃO: Usa o comando nativo do Hyprland para um logout limpo e seguro.
  hyprctl dispatch exit
  ;;
lock)
  hyprlock
  ;;
reboot)
  systemctl reboot
  ;;
shutdown)
  systemctl poweroff
  ;;
suspend)
  # CORREÇÃO: Bloqueia a tela ANTES de suspender para evitar a tela preta.
  hyprlock &
  sleep 1
  systemctl suspend
  ;;
hibernate)
  hyprlock &
  sleep 1
  systemctl hibernate
  ;;
*)
  # Mensagem de erro se nenhuma opção válida for passada
  echo "Opção inválida: $1"
  exit 1
  ;;
esac
