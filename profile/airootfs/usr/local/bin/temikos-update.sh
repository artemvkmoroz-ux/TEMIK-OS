#!/usr/bin/env bash
# TEMIK OS Update Script — реальное обновление системы
set -euo pipefail

LOGO="/usr/share/pixmaps/temikos-logo.png"
BG="/usr/share/backgrounds/temikos.jpg"
LOG="/tmp/temikos-update.log"

# Показываем фон
if command -v feh >/dev/null 2>&1; then
  feh --bg-fill "$BG" &
elif command -v xsetroot >/dev/null 2>&1; then
  xsetroot -solid "#FF7A45"
fi

# Функция обновления (выполняется в фоне)
run_update() {
  {
    echo "# Проверка пакетов..."
    sudo pacman -Sy --noconfirm 2>&1 | tee "$LOG"
    echo "20"

    echo "# Загрузка и установка обновлений..."
    sudo pacman -Su --noconfirm 2>&1 | tee -a "$LOG" &
    PACMAN_PID=$!

    # Пока pacman работает — двигаем прогресс
    PERCENT=20
    while kill -0 $PACMAN_PID 2>/dev/null; do
      PERCENT=$((PERCENT + 2))
      [ $PERCENT -gt 95 ] && PERCENT=95
      echo "$PERCENT"
      sleep 0.5
    done

    wait $PACMAN_PID
    echo "100"
    echo "# Готово!"
  }
}

run_update | yad --progress \
  --title="ТЁМИКОS — Обновление" \
  --text="<span font='28' weight='bold'>ТЁМИКОS</span>\n<span font='16'>Обновление...</span>\n\n<span font='11'>Пожалуйста, не выключайте компьютер</span>" \
  --image="$LOGO" \
  --image-on-top \
  --progress-text="Обновление..." \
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

# Показать результат
if [ $? -eq 0 ]; then
  yad --info --title="ТЁМИКОS" --text="Обновление завершено!" --width=400
fi
