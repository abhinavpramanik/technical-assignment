# Affinity Answers --- Technical Assignment

## Implementation Plan for Antigravity

> **Purpose:** This document is an implementation blueprint for
> completing the full-stack technical assignment described in the
> provided PDF. It translates every requirement from the assignment into
> concrete implementation tasks, repository structure, validation steps,
> and documentation requirements.
>
> **Important:** Do not invent requirements that are not present in the
> assignment. Where the assignment leaves an implementation detail open
> (for example, exact output formatting or library choice), choose a
> simple, readable, maintainable approach and document the decision.

------------------------------------------------------------------------

# 1. Assignment Overview

The assignment evaluates practical skills in:

-   Python programming
-   Web scraping and data extraction
-   SQL and database querying
-   Unix/Linux shell scripting

There are three questions and all three should be implemented.

The overall implementation should prioritize:

1.  Correctness
2.  Readability
3.  Maintainability
4.  Appropriate modularity
5.  Reasonable error handling
6.  Meaningful variable/function names
7.  Useful comments
8.  Avoiding unnecessary complexity
9.  Clear documentation
10. Ability to explain and modify the implementation during a technical
    discussion

The source assignment explicitly states that all three questions should
be attempted and that the solutions should be correct, readable,
maintainable, and easy to understand.

------------------------------------------------------------------------

# 2. Final Repository Structure

Use the following structure unless there is a strong technical reason to
improve it:

``` text
technical-assignment/
├── README.md
├── question1/
│   └── scraper.py
├── question2/
│   └── queries.sql
└── question3/
    └── companies.sh
```

This is the structure explicitly suggested by the assignment.

Keep the repository simple. Do not introduce unnecessary frameworks,
services, Docker configuration, CI pipelines, or additional abstractions
unless they materially improve the solution.

------------------------------------------------------------------------

# 3. Question 1 --- Python Web Scraping

## 3.1 Objective

Build a Python program that extracts product information from the
MDComputers website for a search term supplied by the user.

The assignment identifies the website as **MDComputers** and gives:

``` text
Example search term: external hard drive
```

The program must not hard-code the search term.

------------------------------------------------------------------------

## 3.2 Required User Flow

The intended flow is:

``` text
Start program
    ↓
Ask user for search term
    ↓
Validate/normalize the input
    ↓
Construct the MDComputers search URL
    ↓
Send HTTP request
    ↓
Check for request failure
    ↓
Parse returned HTML
    ↓
Find product entries
    ↓
Extract product name + selling price
    ↓
Handle no-product case
    ↓
Display results clearly
```

------------------------------------------------------------------------

## 3.3 Required Functional Behavior

The program must:

-   Accept a search term as input from the user.
-   Use the search term to construct the appropriate search URL.
-   Retrieve the search-results page.
-   Parse the HTML response.
-   Extract the products listed in the search results.
-   Display the extracted products in a clear and readable format.
-   Work with different search terms.
-   Handle basic request failures.
-   Handle the case where no products are found.

At minimum, each product must contain:

-   Product name
-   Selling price

The assignment does not require extraction of additional product fields,
so avoid unnecessary scraping unless it helps the implementation without
adding complexity.

------------------------------------------------------------------------

## 3.4 Suggested File

``` text
question1/scraper.py
```

------------------------------------------------------------------------

## 3.5 Implementation Design

Keep the Python implementation small and function-oriented.

A suitable logical decomposition is:

``` text
main()
├── get_search_term()
├── build_search_url(search_term)
├── fetch_search_results(url)
├── parse_products(html)
└── display_products(products)
```

The exact function names can differ, but they should clearly communicate
their purpose.

### Function responsibilities

#### `get_search_term()`

Responsibilities:

-   Prompt the user.
-   Read the search term.
-   Remove unnecessary leading/trailing whitespace.
-   Ensure an empty search term is not sent to the scraper.

Example interaction:

``` text
Enter search term: external hard drive
```

If the user submits an empty value, display a useful message and
terminate cleanly or request a valid value.

------------------------------------------------------------------------

#### `build_search_url(search_term)`

Responsibilities:

-   Convert the user-entered search term into the URL format required by
    MDComputers.
-   Properly encode the search term for use in a URL.
-   Do not hard-code a particular search term such as
    `external hard drive`.

Use a URL-encoding mechanism rather than manually replacing spaces and
special characters.

The URL construction logic should be isolated in one place so it is easy
to modify if the website's search URL format changes.

------------------------------------------------------------------------

#### `fetch_search_results(url)`

Responsibilities:

-   Make the HTTP request.
-   Use an appropriate HTTP request library.
-   Check the HTTP response for failure.
-   Return the HTML content when successful.
-   Handle basic request failures.

Consider handling:

-   Connection failures
-   Timeouts
-   HTTP error responses

Use a reasonable timeout instead of allowing the request to wait
indefinitely.

Do not expose a large Python traceback to a normal user for an expected
request failure. Print a concise, useful error message.

------------------------------------------------------------------------

#### `parse_products(html)`

Responsibilities:

-   Parse the returned HTML.
-   Locate product entries.
-   Extract:
    -   Product name
    -   Selling price
-   Return a clean collection of product records.

Use an appropriate HTML parsing library.

Do not rely on fragile assumptions such as a single hard-coded product
name.

The parser should operate on the page structure/classes/selectors used
by the actual search results.

A simple product representation is sufficient, for example:

``` text
[
    {
        "name": "...",
        "price": "..."
    },
    ...
]
```

Or a small tuple/dataclass if that makes the code clearer.

Do not introduce a complicated object hierarchy for two fields.

------------------------------------------------------------------------

## 3.6 Handling Missing/Incomplete Product Data

The parser should be defensive enough to avoid crashing if an individual
product does not contain an expected field.

Recommended behavior:

-   Skip an invalid product entry if the product name or price cannot be
    reliably extracted.
-   Alternatively, represent the missing field clearly if appropriate.
-   Do not crash the complete program because one product card is
    malformed.

The final behavior should be simple and documented if necessary.

------------------------------------------------------------------------

## 3.7 No Products Found

If the request succeeds but no products can be extracted, display a
clear message such as:

``` text
No products found for "external hard drive".
```

Do not treat "no products found" as an HTTP/network failure.

These are separate situations:

``` text
Network/request failure
    → explain that the page could not be retrieved

Successful page + no matching products
    → explain that no products were found
```

------------------------------------------------------------------------

## 3.8 Output Format

The assignment allows any output format as long as it is clear and
readable.

A simple table-like output is recommended:

``` text
Products found:

1. Product Name A — ₹XX,XXX
2. Product Name B — ₹XX,XXX
3. Product Name C — ₹XX,XXX
```

The exact formatting can be changed.

Do not spend significant effort creating a complex terminal UI.

------------------------------------------------------------------------

## 3.9 HTTP and HTML Libraries

The assignment specifically expects:

-   An appropriate library for HTTP requests.
-   An appropriate library for HTML parsing.

A straightforward implementation can use:

``` text
requests
BeautifulSoup
```

If using these dependencies, document them in `README.md`.

The implementation should not add a browser automation framework unless
the actual website behavior makes ordinary HTTP + HTML parsing
insufficient. The assignment specifically asks for retrieval and HTML
parsing, so start with that approach.

------------------------------------------------------------------------

## 3.10 Question 1 Error Handling

At minimum, handle:

### Missing search term

``` text
Enter search term:
```

Should result in a useful validation message.

### Network failure

Examples:

-   No internet connection
-   DNS failure
-   Connection refused
-   Request timeout

### HTTP failure

For example:

``` text
404
500
403
```

Do not silently treat an unsuccessful response as valid HTML.

### No products

A successful request with zero matching products should produce a clear
message.

------------------------------------------------------------------------

## 3.11 Question 1 Code Quality

Follow the assignment's expectations:

-   Meaningful variable names
-   Meaningful function names
-   Appropriate organization
-   Comments only where they explain important logic
-   Avoid unnecessary complexity

Avoid:

-   Huge `main()` function
-   Hard-coded search term
-   Hard-coded scraped product results
-   Excessive classes
-   Unnecessary design patterns
-   Unrelated dependencies

------------------------------------------------------------------------

## 3.12 Question 1 Validation Checklist

Before considering Question 1 complete:

-   [ ] Program starts successfully.
-   [ ] User is prompted for a search term.
-   [ ] Search term is not hard-coded.
-   [ ] Search term is correctly encoded into the search URL.
-   [ ] Search-results page is retrieved.
-   [ ] HTTP failures are handled.
-   [ ] HTML is parsed.
-   [ ] Product names are extracted.
-   [ ] Selling prices are extracted.
-   [ ] Multiple products can be displayed.
-   [ ] Empty/no-result searches are handled.
-   [ ] Output is readable.
-   [ ] Code uses meaningful names.
-   [ ] Code does not contain unnecessary complexity.
-   [ ] Dependencies are documented.
-   [ ] The solution is tested with more than one search term.

------------------------------------------------------------------------

# 4. Question 2 --- SQL and Database

## 4.1 Objective

The SQL questions are based on the public **Rfam MySQL database**.

The assignment indicates that database documentation and connection
details should be used and that the schema/relationships may need to be
explored before writing the queries.

Relevant tables identified by the assignment include:

``` text
family
rfamseq
full_region
taxonomy
clan
clan_membership
```

Do not assume that these are the only tables available. Explore the
schema and verify column names and relationships before finalizing the
queries.

------------------------------------------------------------------------

# 5. Question 2A --- Count Types of Acacia Plants

## Requirement

Write an SQL query to determine how many types of **Acacia plants** are
present in the `taxonomy` table.

The result must be returned using a clearly named column.

### Implementation steps

1.  Inspect the `taxonomy` table.
2.  Identify the column containing the organism/species/type name.
3.  Determine how Acacia entries are represented.
4.  Construct a filter for Acacia.
5.  Count the required records.
6.  Give the output column a descriptive alias.

The final output should have one clearly named column representing the
count.

Example shape:

``` text
+----------------------+
| acacia_type_count    |
+----------------------+
| ...                  |
+----------------------+
```

The exact column name can be chosen, provided it is meaningful.

### Important

Do not guess the schema.

Before writing the final query, inspect:

-   `DESCRIBE taxonomy;`
-   Relevant sample rows.
-   Column meanings.
-   Whether the requested "types" require `COUNT(*)` or
    `COUNT(DISTINCT ...)`.

Use the actual schema/data representation to make this decision.

------------------------------------------------------------------------

# 6. Question 2B --- Wheat Type with Longest DNA Sequence

## Requirement

Write an SQL query to determine which type of **wheat** has the longest
DNA sequence.

The query must use the appropriate information from:

``` text
rfamseq
taxonomy
```

Return:

-   Relevant wheat type
-   DNA sequence length

------------------------------------------------------------------------

## 6.1 Implementation Steps

1.  Inspect the schema of `rfamseq`.
2.  Inspect the schema of `taxonomy`.
3.  Identify the relationship between the two tables.
4.  Identify:
    -   The taxonomy/type name.
    -   The DNA sequence length.
5.  Filter records to wheat.
6.  Sort or otherwise select the longest sequence.
7.  Return the wheat type and sequence length.

The query should correctly handle the possibility of multiple records
having the same maximum length.

Whether to return one record or all tied records should follow the
natural interpretation of "which type ... has the longest DNA sequence"
and the actual data. If a tie is possible, use a robust approach rather
than arbitrarily discarding tied maximums.

------------------------------------------------------------------------

## 6.2 Query Shape

Conceptually:

``` text
rfamseq
   │
   │ join using verified relationship
   ↓
taxonomy
   │
   ↓
filter wheat
   │
   ↓
find maximum sequence length
   │
   ↓
return wheat type + length
```

Do not finalize the join until the Rfam schema has been inspected.

------------------------------------------------------------------------

# 7. Question 2C --- Family Results, Maximum Sequence Length, and Pagination

## Requirement

Generate a list containing:

-   Family name
-   Family accession
-   Maximum DNA sequence length

Only include families where the DNA sequence length is:

``` text
> 1,000,000
```

The results must:

-   Be sorted by DNA sequence length in descending order.
-   Contain 15 results per page.
-   Return the 9th page.

Pagination is explicitly defined:

``` text
Page 1 → results 1–15
Page 2 → results 16–30
...
Page 9 → results 121–135
```

Therefore:

``` text
page size = 15
page number = 9
offset = 120
```

The query must return:

``` text
family accession
family name
maximum sequence length
```

------------------------------------------------------------------------

## 7.1 Implementation Steps

1.  Inspect the relevant Rfam tables.
2.  Determine how families are related to sequences.
3.  Determine the correct source for:
    -   Family name
    -   Family accession
    -   Sequence length
4.  Join the relevant tables.
5.  Group rows by family.
6.  Calculate the maximum DNA sequence length for each family.
7.  Filter to maximum sequence lengths greater than `1,000,000`.
8.  Sort maximum sequence length descending.
9.  Apply pagination:
    -   `LIMIT 15`
    -   `OFFSET 120`
10. Return only the required columns.

------------------------------------------------------------------------

## 7.2 Pagination Calculation

Use the standard formula:

``` text
OFFSET = (page_number - 1) × page_size
       = (9 - 1) × 15
       = 120
```

So the query should effectively request:

``` sql
LIMIT 15 OFFSET 120
```

This corresponds to results 121--135.

------------------------------------------------------------------------

## 7.3 Ordering Stability

Primary requirement:

``` text
maximum DNA sequence length DESC
```

For deterministic output when two families have the same maximum
sequence length, a secondary ordering column may be added if
appropriate, such as family accession.

If adding a secondary sort, ensure the primary requirement remains
descending sequence length.

------------------------------------------------------------------------

# 8. SQL File Organization

Create:

``` text
question2/queries.sql
```

Keep all three SQL queries in this file.

Suggested organization:

``` sql
-- Question 2A
-- Count Acacia plant types
...

-- Question 2B
-- Find wheat type with longest DNA sequence
...

-- Question 2C
-- Find families with maximum DNA sequence length > 1,000,000
-- Return page 9 with 15 results per page
...
```

Use meaningful aliases.

Include comments where they help explain important logic.

Do not submit screenshots instead of SQL queries.

------------------------------------------------------------------------

# 9. SQL Schema Exploration Before Implementation

Before finalizing `queries.sql`, inspect the public Rfam database.

The implementation process should include:

1.  Connecting to the public Rfam MySQL database.
2.  Inspecting relevant tables.
3.  Checking column definitions.
4.  Looking at representative rows.
5.  Determining table relationships.
6.  Testing the queries.
7.  Verifying output columns.
8.  Verifying pagination.
9.  Verifying sorting.
10. Checking edge cases such as ties.

Useful schema exploration operations may include:

``` sql
SHOW TABLES;
```

and:

``` sql
DESCRIBE taxonomy;
DESCRIBE rfamseq;
DESCRIBE family;
DESCRIBE full_region;
DESCRIBE clan;
DESCRIBE clan_membership;
```

Use the actual documentation/schema to determine the correct join
columns rather than guessing.

------------------------------------------------------------------------

# 10. SQL Validation Checklist

### Question 2A

-   [ ] Uses `taxonomy`.
-   [ ] Correctly identifies Acacia entries.
-   [ ] Correctly interprets "types".
-   [ ] Returns a count.
-   [ ] Count column has a meaningful alias.

### Question 2B

-   [ ] Uses `rfamseq`.
-   [ ] Uses `taxonomy`.
-   [ ] Uses the correct relationship between them.
-   [ ] Correctly identifies wheat.
-   [ ] Finds the longest DNA sequence.
-   [ ] Returns wheat type.
-   [ ] Returns DNA sequence length.
-   [ ] Handles ties sensibly if relevant.

### Question 2C

-   [ ] Returns family name.
-   [ ] Returns family accession.
-   [ ] Calculates maximum DNA sequence length.
-   [ ] Filters to `> 1,000,000`.
-   [ ] Sorts by maximum sequence length descending.
-   [ ] Uses 15 records per page.
-   [ ] Returns page 9.
-   [ ] Uses `OFFSET 120`.
-   [ ] Returns only the required fields.
-   [ ] Query has been tested against the public database.

------------------------------------------------------------------------

# 11. Question 3 --- Unix Shell Scripting

## 11.1 Objective

A CSV dataset containing information about companies in the **S&P 500**
is provided.

Dataset:

``` text
S&P 500 Companies — constituents.csv
```

Create a Unix shell script that:

-   Accepts the CSV URL as a command-line argument.
-   Retrieves the CSV data from the supplied URL.
-   Extracts:
    -   Company name
    -   Location
    -   Founding year
-   Sorts the resulting records by founding year.
-   Displays the processed information clearly.

------------------------------------------------------------------------

# 12. Question 3 Script

Create:

``` text
question3/companies.sh
```

The expected invocation is:

``` bash
./companies.sh "DATASET_URL"
```

The URL must be supplied as a command-line argument.

Do **not** hard-code the dataset URL inside the script.

------------------------------------------------------------------------

# 13. Question 3 Processing Flow

Implement the following flow:

``` text
Start script
    ↓
Check command-line argument
    ↓
Validate that URL was provided
    ↓
Retrieve CSV
    ↓
Handle retrieval failure
    ↓
Read CSV header
    ↓
Process data rows
    ↓
Extract company name
location
founding year
    ↓
Sort records by founding year
    ↓
Display readable output
```

------------------------------------------------------------------------

# 14. CSV Handling

The assignment specifically requires the script to:

-   Correctly process the CSV.
-   Handle the CSV header appropriately.

Therefore:

-   Do not treat the header as a company record.
-   Skip the header when processing data rows.
-   Identify the correct CSV columns rather than assuming unrelated
    column positions without checking the supplied dataset.

The implementation should be appropriate for the structure of the
provided CSV.

------------------------------------------------------------------------

# 15. Required Extracted Fields

The resulting records must contain:

``` text
Company Name
Location
Founding Year
```

Do not output unrelated fields unless there is a useful reason.

------------------------------------------------------------------------

# 16. Sorting

Sort the resulting records by:

``` text
Founding Year
```

The assignment does not explicitly require ascending or descending
order.

Choose a sensible ordering, preferably chronological ascending order,
and document the assumption in the README.

If the dataset contains missing founding years:

-   Avoid causing the script to fail.
-   Use a consistent, understandable treatment for missing values.
-   Document the behavior if applicable.

Do not invent founding years.

------------------------------------------------------------------------

# 17. Unix Utilities

The assignment explicitly says standard Unix utilities may be used,
including:

``` text
curl
wget
awk
sed
grep
sort
cut
head
tail
```

Use whichever utilities are appropriate.

A simple implementation will likely use:

``` text
curl + awk + sort
```

or:

``` text
wget + awk + sort
```

Do not use every utility merely because it is listed.

Choose the smallest set of tools that produces a clear and maintainable
solution.

------------------------------------------------------------------------

# 18. Shell Script Error Handling

At minimum handle:

### Missing URL argument

If executed as:

``` bash
./companies.sh
```

print a useful usage/error message and exit with a non-zero status.

For example:

``` text
Usage: ./companies.sh "DATASET_URL"
```

### Dataset retrieval failure

If the URL cannot be retrieved:

-   Display a clear error.
-   Exit with a non-zero status.
-   Do not continue processing an empty/invalid dataset as though
    retrieval succeeded.

### Invalid/empty dataset

If appropriate, handle an empty response or malformed input gracefully.

Do not over-engineer validation beyond what is needed for the
assignment.

------------------------------------------------------------------------

# 19. Shell Script Robustness

The script should:

-   Quote variables where appropriate.
-   Check command failures.
-   Avoid accidentally treating the CSV header as data.
-   Use meaningful variable names.
-   Include comments for non-obvious logic.
-   Avoid unnecessary temporary files if they do not improve clarity.
-   Avoid unnecessary complexity.

If using `curl`, configure it so HTTP failures are detectable by the
script.

------------------------------------------------------------------------

# 20. Question 3 Output

The output should be clear and readable.

For example:

``` text
Company Name                         Location             Founding Year
----------------------------------------------------------------------
Company A                            New York, NY         18XX
Company B                            California, CA       18XX
Company C                            Texas, TX            19XX
```

The exact formatting is a design choice.

The essential requirement is that the processed company name, location,
and founding year are clearly visible and sorted by founding year.

------------------------------------------------------------------------

# 21. Question 3 Validation Checklist

-   [ ] `companies.sh` exists.
-   [ ] Script is executable.
-   [ ] URL is accepted as `$1`.
-   [ ] URL is not hard-coded.
-   [ ] Missing URL argument is handled.
-   [ ] CSV is downloaded from the supplied URL.
-   [ ] Download failure is handled.
-   [ ] CSV header is skipped/handled correctly.
-   [ ] Company name is extracted.
-   [ ] Location is extracted.
-   [ ] Founding year is extracted.
-   [ ] Records are sorted by founding year.
-   [ ] Output is readable.
-   [ ] Standard Unix utilities are used appropriately.
-   [ ] Variable names are meaningful.
-   [ ] Comments are useful but not excessive.
-   [ ] Script avoids unnecessary complexity.

------------------------------------------------------------------------

# 22. README.md Requirements

Create:

``` text
README.md
```

The README must include all of the following:

-   Brief description of the solutions.
-   Prerequisites.
-   Installation/setup instructions where required.
-   Instructions for running each solution.
-   Example input/output where appropriate.
-   Dependencies.
-   Assumptions or limitations.

------------------------------------------------------------------------

# 23. README Suggested Structure

Use a structure similar to:

``` markdown
# Affinity Answers — Technical Assignment

## Overview

Briefly explain that the repository contains solutions for:
1. Python web scraping
2. Rfam SQL queries
3. Unix shell scripting

## Repository Structure

Show the project tree.

## Prerequisites

Explain required software/runtime versions.

## Question 1 — Python Web Scraping

### Dependencies

List Python dependencies.

### Setup

Explain environment setup/install commands.

### Run

Show:

python question1/scraper.py

### Example

Show sample input/output.

### Assumptions / Limitations

Document relevant scraping assumptions.

## Question 2 — SQL

### Database

Explain that the queries target the public Rfam MySQL database.

### Running the Queries

Explain how to execute `question2/queries.sql`.

### Query Overview

Briefly explain 2A, 2B, and 2C.

### Assumptions / Limitations

Document schema/data assumptions if necessary.

## Question 3 — Unix Shell

### Prerequisites

Explain required Unix utilities.

### Run

Show:

./question3/companies.sh "DATASET_URL"

### Example

Show sample output.

### Assumptions / Limitations

Document relevant CSV assumptions.

## Testing

Describe how each solution was tested.

## Design Decisions

Briefly document non-obvious decisions.

## Known Limitations

List genuine limitations only.
```

------------------------------------------------------------------------

# 24. Dependencies

Document all dependencies in `README.md`.

For Python, if using common packages such as:

``` text
requests
beautifulsoup4
```

document them and provide a simple installation command.

For SQL:

-   Document that access to the public Rfam MySQL database is required.
-   Document any database connection/setup requirement needed to execute
    the queries.

For shell:

-   Document required standard Unix utilities.

Do not document libraries/tools that the implementation does not
actually use.

------------------------------------------------------------------------

# 25. Installation Strategy

Keep installation simple.

For Python, a clean setup could be:

``` bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

If `requirements.txt` is added, the README should explain it.

However, do not add files solely for convention if they are unnecessary.
The assignment's required repository structure may be extended where
there is a clear reason.

------------------------------------------------------------------------

# 26. Testing Strategy

Test every question before submission.

## Question 1 Tests

At minimum test:

1.  Normal search:

    ``` text
    external hard drive
    ```

2.  Another valid search term.

3.  Search term with spaces.

4.  Empty search term.

5.  Request/network failure.

6.  Search with no products.

7.  Product entries with missing/unexpected fields if possible.

Verify:

-   URL construction
-   HTTP handling
-   HTML parsing
-   Product extraction
-   Output

------------------------------------------------------------------------

## Question 2 Tests

Run each query against the actual Rfam database.

Verify:

### 2A

-   Count is numeric.
-   Alias is meaningful.
-   Acacia filtering is correct.

### 2B

-   Wheat filtering is correct.
-   Join is correct.
-   Returned length is actually the maximum.

### 2C

-   Only families with maximum sequence length `> 1,000,000` appear.
-   Sorting is descending.
-   Page size is 15.
-   Page 9 begins at result 121.
-   Exactly the appropriate page is returned.
-   Output fields are in the required set.

If there are fewer than 135 qualifying rows, understand and document the
actual number returned rather than fabricating rows.

------------------------------------------------------------------------

## Question 3 Tests

Test:

``` bash
./companies.sh
```

Expected: usage/error message.

Test:

``` bash
./companies.sh "VALID_DATASET_URL"
```

Expected: processed records.

Test an invalid/unreachable URL.

Test that:

-   Header is not printed as a data record.
-   Company name is correct.
-   Location is correct.
-   Founding year is correct.
-   Sorting is correct.

------------------------------------------------------------------------

# 27. Git History

The assignment explicitly asks for meaningful Git commits.

Do not make one giant commit containing the entire finished assignment.

Use a reasonable development history.

Example:

``` text
Initial repository structure
Add Question 1 scraper
Improve Question 1 error handling
Add Question 2 SQL queries
Test and refine Rfam queries
Add Question 3 shell script
Add README documentation
Final validation and cleanup
```

Commit messages should describe the change.

Avoid commits such as:

``` text
stuff
changes
final
final2
asdf
```

The goal is to show a reasonable development history.

------------------------------------------------------------------------

# 28. Suggested Implementation Order

Implement in this order:

## Phase 1 --- Repository

1.  Create repository.

2.  Create:

    ``` text
    README.md
    question1/
    question2/
    question3/
    ```

3.  Add initial Git commit.

## Phase 2 --- Question 1

1.  Investigate the MDComputers search URL format.
2.  Inspect the search-results HTML.
3.  Identify product-card selectors/structure.
4.  Implement input handling.
5.  Implement URL construction.
6.  Implement HTTP retrieval.
7.  Implement HTML parsing.
8.  Extract product names.
9.  Extract selling prices.
10. Implement readable output.
11. Add error handling.
12. Test multiple searches.
13. Commit.

## Phase 3 --- Question 2

1.  Connect to/explore Rfam.
2.  Inspect schema.
3.  Identify relationships.
4.  Implement 2A.
5.  Test 2A.
6.  Implement 2B.
7.  Test 2B.
8.  Implement 2C.
9.  Test pagination and ordering.
10. Add comments.
11. Commit.

## Phase 4 --- Question 3

1.  Inspect the supplied CSV structure.
2.  Identify the required columns.
3.  Implement argument validation.
4.  Implement URL retrieval.
5.  Implement CSV/header handling.
6.  Extract required fields.
7.  Sort by founding year.
8.  Format output.
9.  Add error handling.
10. Test.
11. Make script executable.
12. Commit.

## Phase 5 --- Documentation

1.  Complete README.
2.  Document prerequisites.
3.  Document dependencies.
4.  Document setup.
5.  Document commands.
6.  Add example input/output.
7.  Document assumptions/limitations.
8.  Commit.

## Phase 6 --- Final Review

Run the full checklist in this document.

Then:

-   Inspect all source files.
-   Remove dead code.
-   Remove debug prints.
-   Remove unnecessary dependencies.
-   Check formatting.
-   Verify executable permissions.
-   Verify Git history.
-   Verify README instructions.
-   Run all three solutions from a clean environment where practical.

------------------------------------------------------------------------

# 29. General Code Quality Rules

The assignment emphasizes implementation quality, not merely getting
output.

Every implementation should satisfy:

### Correctness

The solution should actually solve the requested problem rather than
merely producing expected-looking output.

### Readability

A reviewer should understand the code quickly.

### Maintainability

Separate logically different responsibilities.

### Modularity

Use functions where they make the implementation easier to understand.

Do not create functions merely to make the file longer.

### Error handling

Handle basic expected failures.

### Naming

Prefer:

``` text
search_term
search_url
response
products
founding_year
sequence_length
family_accession
```

over vague names such as:

``` text
x
data1
tmp
foo
```

### Comments

Comments should explain **why** something non-obvious is done.

Avoid comments that merely restate obvious code.

Bad:

``` python
# Loop through products
for product in products:
```

Better:

``` python
# Skip cards that do not contain both required fields.
```

### Complexity

Prefer straightforward implementations.

Do not introduce:

-   unnecessary classes
-   unnecessary frameworks
-   excessive abstraction
-   complicated parsing pipelines
-   unnecessary configuration systems

------------------------------------------------------------------------

# 30. Technical Discussion Preparation

The assignment explicitly says the candidate may be asked to:

-   Explain the approach.
-   Explain why a particular implementation was selected.
-   Explain an SQL query or join.
-   Explain a Unix command used in the script.
-   Modify part of the solution.
-   Handle an additional scenario or edge case.

Therefore, implementation must be understandable by the person who wrote
it.

Prepare to explain:

## Question 1

-   How the search URL is constructed.
-   Why URL encoding is needed.
-   Which HTML elements represent products.
-   How product names are extracted.
-   How prices are extracted.
-   What happens when the request fails.
-   What happens when no products are found.
-   Why the selected HTTP and HTML libraries were used.

## Question 2

-   What each relevant table represents.
-   Why the selected tables are joined.
-   Which columns establish the relationship.
-   How Acacia filtering works.
-   How wheat filtering works.
-   How the maximum sequence length is calculated.
-   Why `GROUP BY` is required where applicable.
-   Why `HAVING` may be required after aggregation where applicable.
-   Why page 9 uses `OFFSET 120`.
-   How `LIMIT 15 OFFSET 120` maps to results 121--135.

## Question 3

-   How command-line arguments work.
-   How `$1` represents the first argument.
-   How the CSV is downloaded.
-   How retrieval failure is detected.
-   How the header is skipped.
-   Why `awk`/`sort`/other utilities were selected.
-   How fields are extracted.
-   How records are sorted.
-   What happens when the URL is missing or invalid.

------------------------------------------------------------------------

# 31. Important Implementation Decisions

## Do not hard-code user inputs

Question 1:

``` text
Search term must be supplied by user.
```

Question 3:

``` text
Dataset URL must be supplied as command-line argument.
```

The assignment explicitly requires both.

------------------------------------------------------------------------

## Do not hard-code scraped results

The Python solution must actually retrieve and parse the website.

Do not implement:

``` text
if search_term == "external hard drive":
    return predefined_products
```

------------------------------------------------------------------------

## Do not hard-code SQL results

The SQL file must contain queries, not copied result values.

------------------------------------------------------------------------

## Do not hard-code CSV data

The shell script must download and process the supplied URL.

------------------------------------------------------------------------

# 32. Assumptions and Limitations

Document only genuine assumptions/limitations.

Potential areas to document:

### Question 1

-   Website HTML structure can change.
-   Scraping depends on the site's current search-result markup.
-   Network connectivity is required.

### Question 2

-   Queries depend on the public Rfam database schema/data.
-   Database availability may change.
-   Query behavior should be verified against the current public schema.

### Question 3

-   The script expects the supplied URL to point to the expected S&P 500
    CSV structure.
-   CSV parsing strategy should match the actual dataset structure.
-   Unix utilities are required.

Do not present these as failures of the implementation; they are normal
external dependencies.

------------------------------------------------------------------------

# 33. Final Submission Structure

Before submission, the repository should look approximately like:

``` text
technical-assignment/
├── README.md
├── question1/
│   └── scraper.py
├── question2/
│   └── queries.sql
└── question3/
    └── companies.sh
```

Optional supporting files may be added only when they provide a clear
purpose, such as:

``` text
requirements.txt
```

for Python dependencies.

Do not add generated output, debug logs, downloaded datasets, virtual
environments, or editor-specific files to the repository unless there is
a specific reason.

------------------------------------------------------------------------

# 34. Final Submission Checklist

Use this as the final gate before submitting.

## All Questions

-   [ ] All three questions have been attempted.
-   [ ] All code is readable.
-   [ ] Code is maintainable.
-   [ ] Functions/modularity are appropriate.
-   [ ] Basic errors are handled.
-   [ ] Variable/function names are meaningful.
-   [ ] Comments are useful.
-   [ ] No unnecessary complexity exists.
-   [ ] Input values are not unnecessarily hard-coded.
-   [ ] Dependencies are documented.
-   [ ] README exists.
-   [ ] README contains setup and execution instructions.
-   [ ] README contains assumptions/limitations.
-   [ ] Git history contains meaningful commits.
-   [ ] Complete solution is understood by the implementer.

## Question 1

-   [ ] Python program works correctly.
-   [ ] Search term is accepted from user.
-   [ ] Search term is used to build search URL.
-   [ ] Search-results page is retrieved.
-   [ ] HTML response is parsed.
-   [ ] Products are extracted.
-   [ ] Product name is extracted.
-   [ ] Selling price is extracted.
-   [ ] Results are displayed clearly.
-   [ ] Request failures are handled.
-   [ ] No-product cases are handled.
-   [ ] Multiple search terms work.

## Question 2

-   [ ] All three SQL queries are in `queries.sql`.
-   [ ] Query A counts Acacia plant types.
-   [ ] Query A has a clear result alias.
-   [ ] Query B uses `rfamseq` and `taxonomy`.
-   [ ] Query B returns the wheat type.
-   [ ] Query B returns DNA sequence length.
-   [ ] Query C returns family name.
-   [ ] Query C returns family accession.
-   [ ] Query C returns maximum DNA sequence length.
-   [ ] Query C filters values greater than 1,000,000.
-   [ ] Query C sorts descending.
-   [ ] Query C uses 15 results per page.
-   [ ] Query C returns page 9.
-   [ ] Query C therefore uses offset 120.
-   [ ] Queries have been tested.

## Question 3

-   [ ] Shell script exists.
-   [ ] Script accepts URL as command-line argument.
-   [ ] URL is not hard-coded.
-   [ ] CSV is retrieved.
-   [ ] Header is handled correctly.
-   [ ] Company name is extracted.
-   [ ] Location is extracted.
-   [ ] Founding year is extracted.
-   [ ] Records are sorted by founding year.
-   [ ] Output is readable.
-   [ ] Missing argument is handled.
-   [ ] Retrieval failure is handled.
-   [ ] Appropriate Unix utilities are used.
-   [ ] Script is executable.

## GitHub

-   [ ] Repository contains all required files.
-   [ ] Repository name is clear.
-   [ ] Commits show reasonable development history.
-   [ ] No debug files/secrets are committed.
-   [ ] README is complete.
-   [ ] Final repository can be cloned and followed from the README.

------------------------------------------------------------------------

# 35. Submission

The assignment states that the GitHub repository link must be submitted
through the provided submission channel.

Submission link specified in the assignment:

``` text
https://forms.gle/jT2ZRDb5aU9oJKqX6
```

The final submission should therefore be:

``` text
GitHub repository
    ↓
Contains Question 1 + Question 2 + Question 3
    ↓
README explains setup and usage
    ↓
Tested implementation
    ↓
Submit repository link through the provided submission form
```

------------------------------------------------------------------------

# 36. Antigravity Implementation Instructions

Implement the assignment in the repository according to the plan above.

Follow these principles while implementing:

1.  **Inspect before implementing.**

    -   Inspect the current MDComputers search page structure before
        choosing selectors.
    -   Inspect the Rfam schema before writing joins.
    -   Inspect the supplied CSV structure before choosing column
        extraction logic.

2.  **Do not guess schema or HTML selectors when they can be verified.**

3.  **Keep the implementation simple.** The assignment explicitly values
    avoiding unnecessary complexity.

4.  **Keep each question independent.** Question 1 should not depend on
    Question 2 or Question 3.

5.  **Use meaningful names.**

6.  **Handle basic errors explicitly.**

7.  **Do not hard-code user-provided inputs.**

8.  **Test each question against its real input/source.**

9.  **Document actual assumptions and limitations.**

10. **Create meaningful Git commits throughout implementation.**

11. **Do not replace the required solution with screenshots or copied
    outputs.** The SQL submission must contain actual SQL queries.

12. **Before finishing, perform the complete final submission checklist
    above.**

13. **Make sure the final implementation is understandable enough to
    explain and modify during a technical discussion.**

------------------------------------------------------------------------

# Source Coverage

This implementation plan is derived from the four-page **Affinity
Answers --- Technical Assignment: Full Stack Engineering (Python • SQL •
Unix/Linux)** provided with the task. It covers the requirements for
Questions 1--3, the repository structure, README requirements, Git
history expectations, general evaluation criteria, technical discussion
expectations, and the final submission checklist.
