import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image to demonstrate OpenCV functionality
    output_image_path = "output_image.png"
    cv2.imwrite(output_image_path, sample_image)
    print(f"Image processed and saved as {output_image_path}")
    
    # Generate random filename for the script
    random_filename = generate_random_filename()
    print(f"Saving this script to: {random_filename}")
    
    # Read this script's content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()