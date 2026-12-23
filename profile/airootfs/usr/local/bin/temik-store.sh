#!/usr/bin/env bash
# TEMIK Store — магазин приложений ТЁМИКOS
set -euo pipefail

if command -v gnome-software >/dev/null 2>&1; then
  exec gnome-software
else
  yad --error --title="TEMIK Store" --text="Магазин приложений не установлен." --width=400
fi
