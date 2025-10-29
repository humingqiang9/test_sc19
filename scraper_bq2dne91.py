#!/usr/bin/env python3
"""
Web Scraper - Page Title Extractor
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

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
            print(f"Scraping: {url}")
            # Add headers to avoid being blocked by some websites
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            print(f"Title: {title}\n")
            
            # Be respectful and add a small delay between requests
            time.sleep(1)
            
        except requests.exceptions.RequestException as e:
            print(f"Error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
    
    return results

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Simple example page
        "https://www.python.org"    # Python.org homepage
    ]
    
    print("Starting web scraping for page titles...\n")
    
    results = scrape_page_titles(urls)
    
    print("\n" + "="*50)
    print("Scraping Results:")
    print("="*50)
    
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 30)
    
    # Save results to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 30 + "\n")
    
    print(f"\nResults saved to scraped_titles.txt")

if __name__ == "__main__":
    main()