import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.jpg"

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
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename()
    
    # Check if the file already exists (though unlikely with random names)
    while os.path.exists(random_filename):
        random_filename = generate_random_filename()
    
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

if __name__ == "__main__":
    main()