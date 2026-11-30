#!/bin/bash
# Author: Shagun Chaudhary
# Description: Creates a compressed backup archive of a target folder and logs the result.

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Directory '$SOURCE_FOLDER' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

FILE_SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
echo "Backup successful: ${ARCHIVE_NAME} (Size: ${FILE_SIZE})"

echo "[$(date +"%Y-%m-%d %H:%M:%S")] SUCCESS: Created ${ARCHIVE_NAME} (${FILE_SIZE}) from ${SOURCE_FOLDER}" >> "${BACKUP_DIR}/backup.log"
