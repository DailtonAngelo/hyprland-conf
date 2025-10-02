#!/bin/bash

# --- Script para suspender o sistema de forma inteligente ---
# Evita a suspensão se houver áudio ou vídeo em reprodução.

# 1. Verifica se algum player de mídia (VLC, Spotify, Firefox, etc.) está "Playing"
#    playerctl é a forma mais moderna e confiável de verificar isso.
is_playing=$(playerctl status 2>/dev/null)

if [ "$is_playing" = "Playing" ]; then
  echo "Mídia em reprodução detectada (via playerctl). Suspensão cancelada."
  exit 0
fi

# 2. Verifica se algum aplicativo está emitindo som (ex: jogos, chamadas de voz)
#    Esta é uma segunda camada de verificação para casos que o playerctl não pega.
is_audible=$(pactl list short sink-inputs | wc -l)

if [ "$is_audible" -gt 0 ]; then
  echo "Fluxo de áudio ativo detectado (via pactl). Suspensão cancelada."
  exit 0
fi

# Se nenhuma mídia foi detectada, prossegue com a suspensão
echo "Nenhuma mídia ativa. O sistema será suspenso."

# 3. Trava a tela e aguarda um instante para garantir que o processo inicie
#    O 'sleep 1' é crucial para evitar a condição de corrida.
swaylock -f -c 000000 &
sleep 1

# 4. Suspende o sistema
systemctl suspend
