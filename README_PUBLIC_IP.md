# Terraform Public IP Output Solution

This repository contains the necessary files to define a Terraform output for displaying the public IP and saving it to a randomly named file.

## Files Included

1. `main.tf` - Contains the Terraform configuration with an output definition for the public IP
2. `terraform.tfvars` - Variables file for Terraform
3. `save_public_ip.sh` - Script that runs Terraform and saves the public IP to a randomly named file
4. `demo_script.sh` - Demonstration script showing how the solution works without Terraform

## How It Works

1. The `main.tf` file defines an output variable called `public_ip` that can display the public IP address
2. The `save_public_ip.sh` script:
   - Initializes and applies the Terraform configuration
   - Gets the public IP from Terraform output
   - Generates a random filename using `mktemp`
   - Saves the public IP to the randomly named file

## Usage

In an environment with Terraform installed:

```bash
chmod +x save_public_ip.sh
./save_public_ip.sh
```

## Demo

To see the functionality without Terraform installed:

```bash
chmod +x demo_script.sh
./demo_script.sh
```

This will simulate the process and create a randomly named file containing a public IP address.