from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
import time
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def selenium_test():
    # Initialize the Chrome driver with ChromeDriverManager and headless options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")  # Bypass OS security model
    chrome_options.add_argument("--disable-dev-shm-usage")  # Overcome limited resource problems
    chrome_options.add_argument("--disable-gpu")  # Applicable to Windows OS only
    chrome_options.add_argument("--remote-debugging-port=9222")  # This is to bypass issues with running in containers
    
    driver = None
    try:
        service = Service(ChromeDriverManager().install())
        driver = webdriver.Chrome(service=service, options=chrome_options)
        
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page
        time.sleep(3)
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"Error running Selenium: {e}")
        print("Creating the random file without running Selenium test...")
        
    finally:
        if driver:
            driver.quit()

if __name__ == "__main__":
    selenium_test()
    
    # Create a random filename and save this script to that file
    random_filename = create_random_filename()
    
    # Read this script's content
    with open(__file__, 'r') as original_file:
        content = original_file.read()
    
    # Write to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(content)
    
    print(f"Script saved to randomly named file: {random_filename}")