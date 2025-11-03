#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def call_rest_api(url, output_filename=None):
    """
    Calls a REST API and saves the response to a file.
    
    Args:
        url (str): The API endpoint to call
        output_filename (str, optional): Name of file to save response to
    
    Returns:
        str: The name of the file where response was saved
    """
    try:
        # Make the API request
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Get the JSON response
        data = response.json()
        
        # Generate a random filename if not provided
        if output_filename is None:
            random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
            output_filename = f"{random_name}.json"
        
        # Save the response to the file
        with open(output_filename, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=2)
        
        print(f"API response saved to {output_filename}")
        return output_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"Error decoding JSON response: {e}")
        return None
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return None

if __name__ == "__main__":
    # Example API call to JSONPlaceholder (a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Call the API and save the response
    saved_file = call_rest_api(api_url)
    
    if saved_file:
        print(f"Successfully saved API response to {saved_file}")
    else:
        print("Failed to save API response")