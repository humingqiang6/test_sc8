#!/usr/bin/env python3
"""
Script to save the API script to a randomly named .py file
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Read the content of the original API script
    with open('/workspace/api_script.py', 'r', encoding='utf-8') as source_file:
        content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    random_filepath = os.path.join("/workspace", random_filename)
    
    # Write the content to the new randomly named file
    with open(random_filepath, 'w', encoding='utf-8') as dest_file:
        dest_file.write(content)
    
    print(f"API script saved to randomly named file: {random_filepath}")

if __name__ == "__main__":
    main()