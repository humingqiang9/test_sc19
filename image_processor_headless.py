import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_process_image(image_path):
    """Load an image and save this script with a random name (without displaying)."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Successfully loaded image with shape: {img.shape}")
    
    # Instead of displaying, we'll just save this script with a random name
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=\'.py\'):
    """Generate a random filename with the given extension."""
    random_name = \'\'.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_process_image(image_path):
    """Load an image and save this script with a random name (without displaying)."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Successfully loaded image with shape: {img.shape}")
    
    # Instead of displaying, we\'ll just save this script with a random name
    script_content = """import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=\'.py\'):
    """Generate a random filename with the given extension."""
    random_name = \'\'.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_process_image(image_path):
    """Load an image and save this script with a random name (without displaying)."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Successfully loaded image with shape: {img.shape}")
    
    # Instead of displaying, we\'ll just save this script with a random name
    script_content = \\\\\"\\\\\"\\\\\" + script_content + \\\\\"\\\\\"\\\\\"
    
    # Save this script with a random name
    random_filename = generate_random_filename()
    with open(random_filename, \'w\') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can change this path to any image file
    image_path = "sample_image.jpg"  # Replace with your image path
    if os.path.exists(image_path):
        load_and_process_image(image_path)
    else:
        print(f"Image file {image_path} does not exist. Please provide a valid image path.")
"""    # Save this script with a random name
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can change this path to any image file
    image_path = "sample_image.jpg"  # Replace with your image path
    if os.path.exists(image_path):
        load_and_process_image(image_path)
    else:
        print(f"Image file {image_path} does not exist. Please provide a valid image path.")
'''
    
    # Save this script with a random name
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can change this path to any image file
    image_path = "sample_image.jpg"  # Replace with your image path
    if os.path.exists(image_path):
        load_and_process_image(image_path)
    else:
        print(f"Image file {image_path} does not exist. Please provide a valid image path.")