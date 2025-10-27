import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test():
    """Create the Selenium test content"""
    test_content = '''from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def test_open_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in background
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to ensure page loads
        time.sleep(2)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''
    return test_content

# Create the Selenium test content
selenium_test_code = create_selenium_test()

# Generate a random filename
random_filename = create_random_filename()

# Write the test to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_test_code)

print(f"Selenium test saved to: {random_filename}")