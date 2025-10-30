import os
import random
import string
import shutil

# Read the original VBA macro
with open('/workspace/format_excel_macro.bas', 'r') as f:
    vba_content = f.read()

# Generate a random filename with .vba extension
def generate_random_filename():
    # Create a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

# Generate random filename
random_filename = generate_random_filename()
random_filepath = f"/workspace/{random_filename}"

# Write the VBA content to the randomly named file
with open(random_filepath, 'w') as f:
    f.write(vba_content)

print(f"VBA macro saved to randomly named file: {random_filename}")
print("File contents:")
print(vba_content)