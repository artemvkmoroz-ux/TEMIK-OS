#!/usr/bin/env bash
# TEMIK OS Update Screen
set -euo pipefail

LOGO="/usr/share/pixmaps/temikos-logo.png"
BG="/usr/share/backgrounds/temikos.jpg"

if command -v feh >/dev/null 2>&1; then
  feh --bg-fill "$BG" &
elif command -v xsetroot >/dev/null 2>&1; then
  xsetroot -solid "#FF7A45"
fi

(
  echo "5"
  echo "# Проверка пакетов..."
  sleep 1
  echo "20"
  echo "# Загрузка обновлений..."
  sleep 1
  echo "45"
  echo "# Установка..."
  sleep 1
  echo "70"
  echo "# Настройка..."
  sleep 1
  echo "90"
  echo "# Почти готово..."
  sleep 1
  echo "100"
) | yad --progress \
  --title="ТЁМИКОS — Обновление" \
  --text="<span font='28' weight='bold'>ТЁМИКОS</span>\n<span font='16'>Обновление...</span>\n\n<span font='11'>Пожалуйста, не выключайте компьютер</span>" \
  --image="$LOGO" \
  --image-on-top \
  --progress-text="" \
  --percentage=0 \
  --width=900 --height=520 \
  --undecorated \
  --skip-taskbar \
  --center \
  --no-buttons \
  --fixed \
  --borders=0 \
  --foreground="#ffffff" \
  --background="#FF7A45"
