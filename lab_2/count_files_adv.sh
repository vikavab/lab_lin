#!/bin/bash

TARGET_DIR=${1:-"/etc"}
EXT=$2
MODE=$3

if [ ! -d "$TARGET_DIR" ]; then
    echo "Помилка: директорія $TARGET_DIR не існує"
    exit 1
fi

if [ "$MODE" = "rec" ]; then
    DEPTH=""
else
    DEPTH="-maxdepth 1"
fi

if [ -n "$EXT" ]; then
    NAME_FILTER="-name *.$EXT"
else
    NAME_FILTER=""
fi

file_count=$(find "$TARGET_DIR" $DEPTH -type f $NAME_FILTER 2>/dev/null | wc -l)
total_size=$(find "$TARGET_DIR" $DEPTH -type f $NAME_FILTER -exec du -ch {} + 2>/dev/null | tail -n 1 | cut -f1)

echo "Директорія: $TARGET_DIR"
echo "Знайдено файлів: $file_count"
echo "Загальний розмір: ${total_size:-0}"
