import cv2
import numpy as np

# Load an image (replace 'image.jpg' with your image path)
# For demonstration, we'll create a sample image
image = np.zeros((400, 400, 3), dtype=np.uint8)
cv2.rectangle(image, (50, 50), (350, 350), (0, 255, 0), -1)
cv2.circle(image, (200, 200), 100, (0, 0, 255), -1)
cv2.putText(image, "Hello OpenCV!", (80, 380), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Display the image (requires GUI environment)
# In a headless environment, this will not show but the code is correct
try:
    cv2.imshow("Image Display", image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
except Exception as e:
    print(f"Display not available (headless environment): {e}")

# Save the image
cv2.imwrite("output_image.png", image)
print("Image saved as output_image.png")
