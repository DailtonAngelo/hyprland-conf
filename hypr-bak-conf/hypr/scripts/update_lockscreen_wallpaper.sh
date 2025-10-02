#!/bin/bash

# --- Script de Atualização do Wallpaper do Lockscreen (Versão Definitiva) ---

# Define os caminhos corretos
WAYPAPER_CONFIG_INI="/home/$USER/.config/waypaper/config.ini"
LOCKSCREEN_LINK="/home/$USER/.config/hypr/current_wallpaper"

# 1. Verifica se o arquivo de configuração do waypaper existe
if [ -f "$WAYPAPER_CONFIG_INI" ]; then

  # 2. Lê a linha que contém "wallpaper =" e extrai apenas o caminho da imagem
  #    grep -> encontra a linha
  #    awk -> divide a linha no '= ' e pega a segunda parte (o caminho)
  CURRENT_WALLPAPER_PATH=$(grep '^wallpaper =' "$WAYPAPER_CONFIG_INI" | awk -F '= ' '{print $2}')

  # 3. Verifica se o caminho extraído realmente aponta para um arquivo existente
  if [ -f "$CURRENT_WALLPAPER_PATH" ]; then
    # 4. Cria ou atualiza o link simbólico
    ln -sf "$CURRENT_WALLPAPER_PATH" "$LOCKSCREEN_LINK"
    echo "✅ Sucesso! Link para o lockscreen foi atualizado para: $CURRENT_WALLPAPER_PATH"
  else
    echo "❌ Erro: O caminho '$CURRENT_WALLPAPER_PATH' encontrado no config.ini não é um arquivo válido."
    exit 1
  fi
else
  echo "❌ Erro: Não foi possível encontrar o arquivo de configuração do waypaper em '$WAYPAPER_CONFIG_INI'."
  exit 1
fi
