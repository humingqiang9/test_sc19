import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Read the content of the API script
    with open('/workspace/api_script.py', 'r') as source_file:
        content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the content to the randomly named file
    with open(random_filepath, 'w') as target_file:
        target_file.write(content)
    
    print(f"API script saved to randomly named file: {random_filepath}")

if __name__ == "__main__":
    main()