import sys
import urllib.parse
import requests
from bs4 import BeautifulSoup

if hasattr(sys.stdout, 'reconfigure'):
    sys.stdout.reconfigure(encoding='utf-8')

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
    except Exception as e:
        print(f"Error reading input: {e}")
        sys.exit(1)

def build_search_url(search_term):
    """
    Construct the MDComputers search URL.
    """
    encoded_term = urllib.parse.quote_plus(search_term)
    url = f"https://mdcomputers.in/index.php?category_id=0&search={encoded_term}&submit_search=&route=product%2Fsearch"
    return url

def fetch_search_results(url):
    """
    Fetch the search results page.
    """
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    try:
        response = requests.get(url, headers=headers, timeout=15)
        response.raise_for_status()
        return response.text
    except requests.exceptions.Timeout:
        print("Error: Request timed out. Please check your internet connection and try again.")
        sys.exit(1)
    except requests.exceptions.ConnectionError:
        print("Error: Failed to connect to the server. Please check your internet connection.")
        sys.exit(1)
    except requests.exceptions.HTTPError as e:
        print(f"Error: HTTP request failed ({e}).")
        sys.exit(1)
    except requests.exceptions.RequestException as e:
        print(f"Error: An unexpected network error occurred ({e}).")
        sys.exit(1)

def parse_products(html):
    """
    Parse the HTML and extract product names and prices.
    Returns a list of dictionaries with 'name' and 'price' keys.
    """
    soup = BeautifulSoup(html, 'html.parser')
    products = soup.find_all('div', class_='product-wrapper')
    
    extracted_products = []
    
    for product in products:
        try:
            # Extract Name
            name_elem = product.find('h3', class_='product-entities-title')
            if name_elem and name_elem.find('a'):
                name = name_elem.find('a').text.strip()
            else:
                continue # Skip if name cannot be found reliably
            
            # Extract Price
            price_elem = product.find('span', class_='price')
            if not price_elem:
                continue
                
            # Look for discounted price first
            ins_elem = price_elem.find('span', class_='ins')
            if ins_elem and ins_elem.find('span', class_='amount'):
                price = ins_elem.find('span', class_='amount').text.strip()
            else:
                # Regular price
                amount_elem = price_elem.find('span', class_='amount')
                if amount_elem:
                    price = amount_elem.text.strip()
                else:
                    continue # Skip if price cannot be found reliably
            
            extracted_products.append({
                'name': name,
                'price': price
            })
            
        except Exception:
            # Skip invalid/malformed product cards without crashing
            continue
            
    return extracted_products

def display_products(products, search_term):
    """
    Display the extracted products in a clear format.
    """
    if not products:
        print(f"No products found for \"{search_term}\".")
        return
        
    print(f"\nProducts found for \"{search_term}\":\n")
    for idx, product in enumerate(products, start=1):
        # The price extracted often has some extra spaces/newlines, clean it up
        clean_price = " ".join(product['price'].split())
        print(f"{idx}. {product['name']} — {clean_price}")

def main():
    search_term = get_search_term()
    url = build_search_url(search_term)
    html_content = fetch_search_results(url)
    products = parse_products(html_content)
    display_products(products, search_term)

if __name__ == "__main__":
    main()
