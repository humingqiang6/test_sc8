import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext="py"):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.{ext}"

def main():
    # Load an image
    image_path = 'sample_image.jpg'
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Skip displaying the image since we're in a headless environment
    print("Image loaded. Skipping display in headless environment...")
    
    # Save the image with a random filename
    random_img_filename = generate_random_filename("jpg")
    success = cv2.imwrite(random_img_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_img_filename}")
    else:
        print(f"Failed to save image as: {random_img_filename}")

# Save this script with a random .py filename
script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext="py"):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.{ext}"

def main():
    # Load an image
    image_path = 'sample_image.jpg'
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {{image_path}}")
        return
    
    print(f"Image loaded successfully with shape: {{img.shape}}")
    
    # Skip displaying the image since we're in a headless environment
    print("Image loaded. Skipping display in headless environment...")
    
    # Save the image with a random filename
    random_img_filename = generate_random_filename("jpg")
    success = cv2.imwrite(random_img_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_img_filename}")
    else:
        print(f"Failed to save image as: {random_img_filename}")

if __name__ == "__main__":
    main()'''

# Generate random .py filename and save this script
random_py_filename = generate_random_filename("py")
with open(random_py_filename, 'w') as f:
    f.write(script_content)

print(f"Python script saved with random name: {random_py_filename}")

if __name__ == "__main__":
    main()