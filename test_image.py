import cv2
import numpy as np

# Create a simple test image
width, height = 300, 300
image = np.zeros((height, width, 3), dtype=np.uint8)

# Create a simple pattern
for i in range(0, height, 20):
    for j in range(0, width, 20):
        color = [np.random.randint(0, 255), np.random.randint(0, 255), np.random.randint(0, 255)]
        image = cv2.rectangle(image, (j, i), (j+10, i+10), color, -1)

# Save the test image
cv2.imwrite('test_pattern.jpg', image)
print("Test image 'test_pattern.jpg' created successfully!")