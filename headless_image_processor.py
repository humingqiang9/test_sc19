import cv2
import sys
import os

def main(image_path):
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if we're in a headless environment
    # Try to display the image, but handle the case where display is not available
    try:
        # Display the image
        cv2.imshow('Loaded Image', image)
        
        # Wait for a key press and then close the window
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully (in environments that support GUI)")
    except cv2.error as e:
        print(f"Could not display image in this environment (headless): {e}")
        print("Image loaded successfully but display not available in this environment")
    
    # Save the image to demonstrate save functionality
    output_path = "processed_" + os.path.basename(image_path)
    cv2.imwrite(output_path, image)
    print(f"Image also saved as: {output_path}")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python script.py <image_path>")
        sys.exit(1)
    
    image_path = sys.argv[1]
    main(image_path)