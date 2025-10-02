#!/bin/bash

# Função para trocar o perfil de energia
toggle_profile() {
  CURRENT_PROFILE=$(powerprofilesctl get)
  case "$CURRENT_PROFILE" in
  "power-saver")
    powerprofilesctl set balanced
    notify-send -i "preferences-system-power" "Modo de Energia" "Balanceado Ativado"
    ;;
  "balanced")
    powerprofilesctl set performance
    notify-send -i "power-profile-performance-symbolic" "Modo de Energia" "Desempenho Ativado"
    ;;
  "performance")
    powerprofilesctl set power-saver
    notify-send -i "power-profile-power-saver-symbolic" "Modo de Energia" "Economia Ativada"
    ;;
  esac
}

# Verifica se o script foi chamado com o argumento "toggle" (pelo clique na Waybar)
if [[ "$1" == "toggle" ]]; then
  toggle_profile
  exit 0
fi

# Lógica para exibir o ícone e a classe na Waybar
CURRENT_PROFILE=$(powerprofilesctl get)
case "$CURRENT_PROFILE" in
"power-saver")
  ICON="leaf" # Ícone de folha (Nerd Fonts)
  CLASS="power-saver"
  TOOLTIP="Modo: Economia de Energia"
  ;;
"balanced")
  ICON="" # Ícone de balança (Nerd Fonts)
  CLASS="balanced"
  TOOLTIP="Modo: Balanceado"
  ;;
"performance")
  ICON="" # Ícone de raio (Nerd Fonts)
  CLASS="performance"
  TOOLTIP="Modo: Desempenho"
  ;;
esac

# Saída em formato JSON para a Waybar
printf '{"text":"%s", "class":"%s", "tooltip":"%s"}\n' "$ICON" "$CLASS" "$TOOLTIP"
