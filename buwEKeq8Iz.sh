#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    local source_dir="$1"
    local dest_base_dir="${2:-./backups}"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /path/to/directory /path/to/backups"
        exit 1
    fi
    
    # Check if source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination base directory if it doesn't exist
    mkdir -p "$dest_base_dir"
    
    # Generate timestamp in YYYY-MM-DD_HH-MM-SS format
    local timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
    
    # Create destination directory with timestamp
    local dest_dir="$dest_base_dir/backup_$(basename "$source_dir")_$timestamp"
    
    echo "Backing up '$source_dir' to '$dest_dir'..."
    
    # Create the destination directory
    mkdir -p "$dest_dir"
    
    # Copy the directory contents (using rsync for better performance and options)
    cp -r "$source_dir"/* "$dest_dir/" 2>/dev/null || cp -r "$source_dir"/. "$dest_dir/" 2>/dev/null
    
    # Check if copy was successful
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully: $dest_dir"
    else
        echo "Error occurred during backup."
        exit 1
    fi
}

# Call the function with command line arguments
backup_directory "$1" "$2"