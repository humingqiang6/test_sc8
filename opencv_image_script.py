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
    # Create a sample image for demonstration
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image, but handle the case where GUI is not available
    try:
        print("Displaying sample image...")
        cv2.imshow('Sample Image', sample_image)
        
        # Wait for a key press
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully!")
    except cv2.error as e:
        print(f"Could not display image (this is expected in headless environments): {e}")
        print("Continuing with the rest of the script...")
    
    # Generate random filename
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