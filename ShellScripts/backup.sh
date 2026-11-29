#!/usr/bin/env bash
# Author: Vansh Singh - Folder Backup Script

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Folder '$SOURCE_FOLDER' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

if [ $? -eq 0 ]; then
  FILE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup created successfully: $ARCHIVE_NAME (Size: $FILE_SIZE)"
  echo "[$TIMESTAMP] SUCCESS: Created $ARCHIVE_NAME ($FILE_SIZE) from $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: Backup failed."
  echo "[$TIMESTAMP] FAILED: Could not back up $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
