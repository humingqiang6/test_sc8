import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """Load and display an image using OpenCV."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return img

def main():
    # For this example, we'll create a simple image since we don't know what images are available
    # Create a sample image (a simple colored rectangle)
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw a rectangle
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    
    # Save the sample image temporarily
    temp_image_path = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_path, sample_img)
    
    # Load and display the image
    loaded_img = load_and_display_image(temp_image_path)
    
    if loaded_img is not None:
        print("Image loaded and displayed successfully!")
        
        # Generate a random .py filename
        random_py_filename = generate_random_filename(".py")
        print(f"Saving script with random name: {random_py_filename}")
        
        # For this example, we'll just copy the current script to the new random name
        # In a real scenario, you would save your actual script content
        script_content = '''import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """Load and display an image using OpenCV."""
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    cv2.imshow('Image', img)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

# Example usage
# load_and_display_image("your_image.jpg")
'''
        
        with open(random_py_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved as {random_py_filename}")
    
    # Clean up the temporary image file
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)

if __name__ == "__main__":
    main()