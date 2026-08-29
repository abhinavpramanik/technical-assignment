import sys
import urllib.parse
import requests
from bs4 import BeautifulSoup

def get_search_term():
    """
    Prompt the user to enter a search term.
    Exit if the input is empty.
    """
    try:
        term = input("Enter search term: ").strip()
        if not term:
            print("Error: Search term cannot be empty.")
            sys.exit(1)
        return term
    except KeyboardInterrupt:
        print("\nOperation cancelled by user.")
        sys.exit(1)

def build_search_url(search_term):
    """
    Construct the MDComputers search URL.
    """
    pass

def fetch_search_results(url):
    """
    Fetch the search results page.
    """
    pass

def parse_products(html):
    """
    Parse the HTML and extract product names and prices.
    """
    pass

def display_products(products, search_term):
    """
    Display the extracted products in a clear format.
    """
    pass

def main():
    pass

if __name__ == "__main__":
    main()
