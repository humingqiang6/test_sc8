import cv2
import numpy as np
import random
import os

def main():
    # Load an image from file
    image_path = '/workspace/test_image.jpg'
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist!")
        return
    
    # Load the image using OpenCV
    image = cv2.imread(image_path)
    
    # Check if image was loaded successfully
    if image is None:
        print(f"Failed to load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press (0 means wait indefinitely)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    
    # Close all OpenCV windows
    cv2.destroyAllWindows()
    
    # Generate a random filename for saving
    random_filename = f"processed_image_{random.randint(1000, 9999)}.jpg"
    output_path = f"/workspace/{random_filename}"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved successfully as: {output_path}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()