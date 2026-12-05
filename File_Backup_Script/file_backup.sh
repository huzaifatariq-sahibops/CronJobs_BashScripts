#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="$SCRIPT_DIR/Source_file.txt"
BACKUP_DIR="$SCRIPT_DIR/Data_Backup_Dir"
TIMESTAMP="$(date +%F-%H-%M-%S)"
BACKUP_NAME="data-backup-$TIMESTAMP.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

if [[ ! -f "$SOURCE_FILE" ]]; then
  echo "Error: source file not found: $SOURCE_FILE" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_PATH" \
  -C "$SCRIPT_DIR" \
  "$(basename -- "$SOURCE_FILE")"

find "$BACKUP_DIR" \
  -type f \
  -name 'data-backup-*.tar.gz' \
  -mtime +7 \
  -delete

echo "Backup completed: $BACKUP_PATH"
