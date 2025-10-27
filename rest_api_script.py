import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using a public API for demonstration (JSONPlaceholder)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()  # Return the JSON response
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Get the content of the current script
    script_content = '''import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using a public API for demonstration (JSONPlaceholder)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()  # Return the JSON response
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Get the content of the current script
    script_content = # This will be replaced with the actual script content
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the API
    data = call_rest_api()
    if data:
        print("API Response:", data)
    
    # Save this script to a random file
    save_script_to_random_file()
'''
    
    # Replace the placeholder with actual content
    script_content = script_content.replace('script_content = # This will be replaced with the actual script content', 
                                           f'script_content = """{script_content}"""')
    
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the API
    data = call_rest_api()
    if data:
        print("API Response:", data)
    
    # Save this script to a random file
    save_script_to_random_file()