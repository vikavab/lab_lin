#!/bin/bash
DEFAULT_DIR="/etc"
[ -f /etc/count-files.conf ] && source /etc/count-files.conf
TARGET_DIR="${1:-$DEFAULT_DIR}"
if [ ! -d "$TARGET_DIR" ]; then
  echo "Помилка: директорія '$TARGET_DIR' не існує" >&2
  exit 1
fi
file_count=$(find "$TARGET_DIR" -maxdepth 1 -type f 2>/dev/null | wc -l)
echo "Директорія: $TARGET_DIR"
echo "Кількість звичайних файлів: $file_count"
