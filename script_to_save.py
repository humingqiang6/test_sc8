import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension for the script"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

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
    random_img_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    success = cv2.imwrite(random_img_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_img_filename}")
    else:
        print(f"Failed to save image as: {random_img_filename}")

if __name__ == "__main__":
    main()