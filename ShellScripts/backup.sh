#!/bin/bash
# Author: Manav (Roll No: 2601730375)
# Description: Creates a timestamped compressed backup of a target folder and logs the result.

set -euo pipefail

# Validate argument count
if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

# Validate source folder existence
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist." >&2
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP="$(date +"%Y-%m-%d_%H-%M-%S")"
BACKUP_FILENAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_FILENAME"

mkdir -p "$BACKUP_DIR"

# Resolve absolute parent and folder name to store clean relative paths in the archive
ABS_SOURCE="$(cd "$SOURCE_FOLDER" && pwd)"
PARENT_DIR="$(dirname "$ABS_SOURCE")"
TARGET_NAME="$(basename "$ABS_SOURCE")"

if tar -czf "$BACKUP_PATH" -C "$PARENT_DIR" "$TARGET_NAME"; then
    BACKUP_SIZE="$(du -h "$BACKUP_PATH" | awk '{print $1}')"
    echo "Backup created successfully: $BACKUP_FILENAME (Size: $BACKUP_SIZE)"
    echo "[$TIMESTAMP] SUCCESS: Backed up '$ABS_SOURCE' -> '$BACKUP_PATH' ($BACKUP_SIZE)" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive." >&2
    echo "[$TIMESTAMP] FAILED: Could not back up '$ABS_SOURCE'" >> "$LOG_FILE"
    exit 1
fi
