import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_script_{timestamp}_{random_string}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and return the image object.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return image

def save_image_processing_script(output_path):
    """
    Save a basic image processing script to the specified path.
    """
    script_content = '''import cv2
import sys

def main(image_path):
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {{image.shape}}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python script.py <image_path>")
        sys.exit(1)
    
    image_path = sys.argv[1]
    main(image_path)
'''
    
    with open(output_path, 'w') as f:
        f.write(script_content)
    
    print(f"Image processing script saved to: {output_path}")

def main():
    # Example usage with a placeholder image
    # Note: In a real scenario, you would provide an actual image path
    print("This script demonstrates loading, displaying, and saving an image processing script.")
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename('.py')
    
    # Save the script with the random name
    save_image_processing_script(random_script_name)
    
    print(f"Created new script file: {random_script_name}")

if __name__ == "__main__":
    main()