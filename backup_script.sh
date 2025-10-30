#!/bin/bash

# Script to create a backup of a file with a random name

if [ $# -eq 0 ]; then
    echo "Usage: $0 <file_to_backup>"
    echo "Example: $0 myfile.txt"
    exit 1
fi

file_to_backup="$1"

# Check if the file exists
if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random filename for the backup
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1)
backup_name="/workspace/${random_name}"

# Create the backup
cp "$file_to_backup" "$backup_name"

echo "Backup created: $backup_name"