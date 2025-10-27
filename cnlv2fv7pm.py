import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and displays the response
    """
    try:
        # Using JSONPlaceholder as a demo API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make the GET request
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

if __name__ == "__main__":
    api_data = call_rest_api()