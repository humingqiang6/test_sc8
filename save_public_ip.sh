#!/bin/bash

# Initialize Terraform
terraform init

# Apply the configuration
terraform apply -auto-approve

# Get the public IP from Terraform output
PUBLIC_IP=$(terraform output -raw public_ip)

# Generate a random filename
RANDOM_FILENAME=$(mktemp --suffix=.txt)

# Save the public IP to the randomly named file
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP ($PUBLIC_IP) saved to file: $RANDOM_FILENAME"

# Also display the output
cat "$RANDOM_FILENAME"