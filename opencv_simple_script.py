import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_image(image_path):
    """Load an image using OpenCV."""
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    print(f"Image loaded successfully with shape: {img.shape}")
    return img

def main():
    # Create a sample image since we don't know what images are available
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw a rectangle
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    
    # Save the sample image temporarily
    temp_image_path = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_path, sample_img)
    
    # Load the image
    loaded_img = load_image(temp_image_path)
    
    if loaded_img is not None:
        print("Image loaded successfully!")
        
        # Generate a random .py filename
        random_py_filename = generate_random_filename(".py")
        print(f"Saving script with random name: {random_py_filename}")
        
        # Create the content for the new Python file
        script_content = '''# OpenCV script to load an image
import cv2
import numpy as np

# Example of loading an image
# img = cv2.imread("your_image.jpg")
# if img is not None:
#     print(f"Image loaded with shape: {{img.shape}}")
# else:
#     print("Could not load image")

print("OpenCV script saved with random filename")
'''
        
        with open(random_py_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved as {random_py_filename}")
    
    # Clean up the temporary image file
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)

if __name__ == "__main__":
    main()