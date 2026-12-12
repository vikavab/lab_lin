#!/bin/bash
DEFAULT_DIR="/etc"
RECURSIVE="no"
[ -f /etc/count-files.conf ] && source /etc/count-files.conf
EXT=""
TARGET_DIR=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h)
      echo "Використання: count_files [-r] [-e .ext] [-h] [директорія]"
      echo "  -r  рахувати разом із підпапками"
      echo "  -e  фільтр за розширенням (наприклад: -e .conf)"
      echo "  -h  показати цю підказку"
      exit 0
      ;;
    -r)
      RECURSIVE="yes"
      shift
      ;;
    -e)
      EXT="$2"
      shift 2
      ;;
    *)
      TARGET_DIR="$1"
      shift
      ;;
  esac
done
TARGET_DIR="${TARGET_DIR:-$DEFAULT_DIR}"
if [ ! -d "$TARGET_DIR" ]; then
  echo "Помилка: директорія '$TARGET_DIR' не існує" >&2
  exit 1
fi
DEPTH_OPT="-maxdepth 1"
[ "$RECURSIVE" = "yes" ] && DEPTH_OPT=""
NAME_OPT=()
if [ -n "$EXT" ]; then
  [[ "$EXT" != .* ]] && EXT=".$EXT"
  NAME_OPT=(-name "*$EXT")
fi
file_count=$(find "$TARGET_DIR" $DEPTH_OPT -type f "${NAME_OPT[@]}" 2>/dev/null | wc -l)
largest_file=$(find "$TARGET_DIR" $DEPTH_OPT -type f "${NAME_OPT[@]}" -printf "%s %p\n" 2>/dev/null | sort -nr | head -n 1)
echo "Директорія: $TARGET_DIR (рекурсивно: $RECURSIVE)"
[ -n "$EXT" ] && echo "Розширення: $EXT"
echo "Кількість звичайних файлів: $file_count"
if [ -n "$largest_file" ]; then
  size_bytes=$(echo "$largest_file" | awk '{print $1}')
  file_path=$(echo "$largest_file" | cut -d' ' -f2-)
  echo "Найбільший файл: $file_path ($size_bytes байт)"
fi
echo "Дата перевірки: $(date +%Y-%m-%d)"
