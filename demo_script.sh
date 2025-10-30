#!/bin/bash

# Simulate getting a public IP (in a real scenario, this would come from terraform output)
PUBLIC_IP="203.0.113.25"

# Generate a random filename with .txt suffix
RANDOM_FILENAME=$(mktemp --suffix=.txt)

# Save the public IP to the randomly named file
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP ($PUBLIC_IP) saved to file: $RANDOM_FILENAME"

# Display the content of the created file
echo "Contents of the file:"
cat "$RANDOM_FILENAME"

echo ""
echo "File details:"
ls -la "$RANDOM_FILENAME"