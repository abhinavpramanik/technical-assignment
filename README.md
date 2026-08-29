# Affinity Answers — Technical Assignment

## Overview

This repository contains solutions for the full-stack technical assignment, covering:
1. **Python web scraping:** Scrapes external hard drives from MDComputers.
2. **Rfam SQL queries:** SQL queries for counting Acacia, finding the longest wheat sequence, and listing sequence families based on length.
3. **Unix shell scripting:** Shell script using `curl` and `awk` to extract and sort S&P 500 company data from a CSV URL.

## Repository Structure

```text
technical-assignment/
├── README.md
├── requirements.txt
├── question1/
│   └── scraper.py
├── question2/
│   └── queries.sql
└── question3/
    └── companies.sh
```

## Prerequisites

- Python 3.6+ (for Question 1)
- Standard Unix utilities (`curl`, `awk`, `sort`) (for Question 3)
- MySQL Client (for testing Question 2 against the public Rfam DB)

## Question 1 — Python Web Scraping

### Dependencies
The Python script uses the `requests` and `beautifulsoup4` libraries.

### Setup
Run the following commands to set up the environment and install dependencies:
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### Run
To execute the web scraper:
```bash
python question1/scraper.py
```
You will be prompted to enter a search term (e.g., "external hard drive"). 

### Example Output
```text
Enter search term: external hard drive

Products found for "external hard drive":

1. Seagate Expansion 1TB External Hard Drive — ₹9,140
2. WD Elements 1TB External Hard Drive — ₹9,290
...
```

### Assumptions / Limitations
- Relies on the current structure of the `mdcomputers.in` HTML. If they significantly alter their product card CSS classes, the parser logic may need updating.
- Requires active network connectivity.

## Question 2 — SQL

### Database
The SQL queries are built to target the public Rfam MySQL database (`mysql-rfam-public.ebi.ac.uk`).

### Running the Queries
You can run the queries in `question2/queries.sql` using a MySQL client:
```bash
mysql -h mysql-rfam-public.ebi.ac.uk -u rfamro -P 4497 -D Rfam < question2/queries.sql
```

### Query Overview
- **Query 2A:** Counts the distinct species types of "Acacia" present in the `taxonomy` table.
- **Query 2B:** Joins `taxonomy` and `rfamseq` to identify the type of wheat ("wheat" or "Triticum") with the longest DNA sequence.
- **Query 2C:** Retrieves families where the max DNA sequence length > 1,000,000. It returns page 9 with 15 results per page (`LIMIT 15 OFFSET 120`).

### Assumptions / Limitations
- The queries rely on the database schema as of the latest Rfam public database exploration.
- "Wheat" types were targeted by matching either `wheat` or `Triticum` within the `species` field.

## Question 3 — Unix Shell

### Run
Provide the dataset URL as a command-line argument:
```bash
./question3/companies.sh "https://raw.githubusercontent.com/datasets/s-and-p-500-companies/master/data/constituents.csv"
```
*(You may need to run `chmod +x question3/companies.sh` beforehand if permissions were lost.)*

### Example Output
```text
Company Name                                  Location                            Founding Year
------------------------------------------------------------------------------------------------
The Bank of New York Mellon                   New York City, New York             1784
State Street Corporation                      Boston, Massachusetts               1792
...
```

### Assumptions / Limitations
- Assumes the CSV has standard headers such as "Security" (or "Company Name"), "Headquarters Location" (or "Location"), and "Founded" (or "Founding Year").
- Uses `awk` to dynamically find the columns.
- Records without a proper founding year are pushed to the bottom of the list.

## Testing Strategy
- **Q1:** Tested with empty input, invalid searches (0 products found), and standard inputs ("external hard drive").
- **Q2:** Evaluated the schemas using `SHOW TABLES` and `DESCRIBE` on the live Rfam DB.
- **Q3:** Tested error handling for empty arguments and invalid URLs. Evaluated using `curl` parsing.
