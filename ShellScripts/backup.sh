
#!/bin/bash

# Author: Priyanshi
# Purpose: Create a compressed backup of a folder

# Check whether an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Store the source folder
SOURCE="$1"

# Check whether the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate current timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Generate backup filename
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"

# Create compressed archive
if tar -czf "$BACKUP_DIR/$BACKUP_FILE" \
    -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then

    # Get backup file size
    SIZE=$(du -h "$BACKUP_DIR/$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    # Append success entry to log
    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE - $SIZE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    echo "$TIMESTAMP - FAILED - $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
