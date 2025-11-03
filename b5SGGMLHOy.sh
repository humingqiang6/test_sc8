#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    # Check if source directory is provided
    if [ -z "$1" ]; then
        echo "Usage: $0 <source_directory> [destination_directory]"
        echo "Example: $0 /path/to/source /path/to/backup/location"
        exit 1
    fi

    SOURCE_DIR="$1"
    DEST_DIR="${2:-./backups}"  # Default to ./backups if not specified
    
    # Check if source directory exists
    if [ ! -d "$SOURCE_DIR" ]; then
        echo "Error: Source directory '$SOURCE_DIR' does not exist."
        exit 1
    fi

    # Create destination directory if it doesn't exist
    mkdir -p "$DEST_DIR"

    # Generate timestamp for backup folder name
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    BACKUP_NAME="backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
    BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

    # Create the backup directory
    mkdir -p "$BACKUP_PATH"

    echo "Starting backup from '$SOURCE_DIR' to '$BACKUP_PATH'..."
    
    # Perform the backup using rsync for efficiency
    if command -v rsync >/dev/null 2>&1; then
        rsync -av --progress "$SOURCE_DIR/" "$BACKUP_PATH/"
    else
        # Fallback to cp if rsync is not available
        cp -r "$SOURCE_DIR"/* "$BACKUP_PATH/" 2>/dev/null
        cp -r "$SOURCE_DIR"/.[^.]* "$BACKUP_PATH/" 2>/dev/null  # Include hidden files
    fi

    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_PATH"
}

# Call the function with all provided arguments
backup_directory "$@"