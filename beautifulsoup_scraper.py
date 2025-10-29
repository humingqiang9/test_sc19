import requests
from bs4 import BeautifulSoup
import random
import string
import os

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename():
    """
    Generate a random Python filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(8))
    return f"scraper_{random_part}.py"

def save_titles_to_file(titles, filename="scraped_titles.txt"):
    """
    Save the scraped titles to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\n")

def save_script_with_random_name():
    """
    Save this script with a random name
    """
    # Get the current script content
    script_content = '''import requests
from bs4 import BeautifulSoup
import random
import string
import os

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename():
    """
    Generate a random Python filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(8))
    return f"scraper_{random_part}.py"

def save_titles_to_file(titles, filename="scraped_titles.txt"):
    """
    Save the scraped titles to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\\n")
            f.write(f"Title: {item['title']}\\n")
            f.write("-" * 50 + "\\n")

def save_script_with_random_name():
    """
    Save this script with a random name
    """
    # Get the current script content
    script_content = # This will be replaced by the actual script content
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Example usage
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    print("\\nScraped titles:")
    for item in titles:
        print(f"{item['url']}: {item['title']}")
    
    save_titles_to_file(titles)
    print(f"\\nTitles saved to scraped_titles.txt")
    
    # Generate and save this script with a random name
    random_script_name = save_script_with_random_name()
    print(f"Randomly named script: {random_script_name}")
'''
    
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Example usage
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped titles:")
    for item in titles:
        print(f"{item['url']}: {item['title']}")
    
    save_titles_to_file(titles)
    print(f"\nTitles saved to scraped_titles.txt")
    
    # Generate and save this script with a random name
    random_script_name = save_script_with_random_name()
    print(f"Randomly named script: {random_script_name}")