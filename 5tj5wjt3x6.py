#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from URLs provided by the user.
"""

import requests
from bs4 import BeautifulSoup
import sys
import os

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            # Make request to the URL
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def main():
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs - in a real scenario, these could come from user input or a file
    example_urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # A simple example page
        "github.com"                 # GitHub (will be prefixed with https://)
    ]
    
    print("Scraping titles from example URLs...")
    results = scrape_page_titles(example_urls)
    
    print("\nScraped Titles:")
    print("-" * 40)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 40)
    
    # Allow user to input additional URLs
    print("\nEnter URLs to scrape (press Enter with empty input to finish):")
    user_urls = []
    while True:
        user_input = input("URL: ").strip()
        if not user_input:
            break
        user_urls.append(user_input)
    
    if user_urls:
        print("\nScraping titles from user-provided URLs...")
        user_results = scrape_page_titles(user_urls)
        
        print("\nUser Results:")
        print("-" * 40)
        for url, title in user_results:
            print(f"URL: {url}")
            print(f"Title: {title}")
            print("-" * 40)

if __name__ == "__main__":
    main()