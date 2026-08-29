# Phase 2: Question 1 - Python Web Scraping

## Objective
Build a Python program (`question1/scraper.py`) that extracts product information (name and selling price) from MDComputers based on a user-provided search term.

## Tasks
1. Investigate the MDComputers search URL format and search-results HTML.
2. Identify product-card selectors and structure.
3. Implement `get_search_term()`: Prompt user for input, validate and normalize it. Do not hard-code the search term.
4. Implement `build_search_url()`: Safely URL-encode the search term.
5. Implement `fetch_search_results()`: Use `requests` to fetch data, handle timeouts, HTTP failures, and connection errors gracefully.
6. Implement `parse_products()`: Use `BeautifulSoup` to extract product name and selling price. Skip malformed entries without crashing.
7. Implement `display_products()`: Output results in a clean format. Handle the "no products found" case cleanly.
8. Test with multiple searches (e.g., "external hard drive", missing term, invalid term, searches yielding no products).
9. Git Commit: "Add Question 1 scraper" and subsequent refinement commits.

## Validation
- Check URL encoding.
- Ensure no hard-coded inputs or scraped results.
- Verify clear display format and error messages.
- Ensure the code has a clear structure without unnecessary complexity.
