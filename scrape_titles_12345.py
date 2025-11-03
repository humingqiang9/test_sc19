#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Extract and clean the title text
            title = title_tag.get_text().strip()
            return title
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def main():
    """
    Main function to demonstrate the scraper
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to demonstrate the functionality
    example_urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Common example site
        "https://httpbin.org/json"   # Test page with JSON (no title)
    ]
    
    for url in example_urls:
        print(f"\nScraping: {url}")
        title = scrape_page_title(url)
        print(f"Title: {title}")
    
    print("\n" + "=" * 40)
    print("To scrape a specific URL, call scrape_page_title('your_url_here')")

if __name__ == "__main__":
    main()