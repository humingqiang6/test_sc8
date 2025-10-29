import cv2
import numpy as np

# Create a sample image with OpenCV
img = np.zeros((300, 300, 3), dtype=np.uint8)
# Add some colored rectangles to make it visible
cv2.rectangle(img, (50, 50), (100, 100), (255, 0, 0), -1)  # Blue rectangle
cv2.rectangle(img, (150, 50), (200, 100), (0, 255, 0), -1)  # Green rectangle
cv2.rectangle(img, (100, 150), (200, 200), (0, 0, 255), -1)  # Red rectangle

cv2.imwrite('sample_image.jpg', img)
print("Sample image created successfully!")