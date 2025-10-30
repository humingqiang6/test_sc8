import cv2
import numpy as np
import random
import string
import os

# Create a synthetic image for demonstration
height, width = 300, 300
image = np.zeros((height, width, 3), dtype=np.uint8)

# Fill the image with some color patterns
image[:150, :150] = [255, 0, 0]    # Blue top-left
image[:150, 150:] = [0, 255, 0]    # Green top-right
image[150:, :150] = [0, 0, 255]    # Red bottom-left
image[150:, 150:] = [255, 255, 0]  # Cyan bottom-right

# Add some text
cv2.putText(image, 'OpenCV Demo', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.jpg"

# Save the image with the random filename
cv2.imwrite(random_filename, image)
print(f"Image saved as: {random_filename}")

# List all .jpg files in the directory to confirm the file was created
jpg_files = [f for f in os.listdir('.') if f.endswith('.jpg')]
print(f"JPG files in current directory: {jpg_files}")