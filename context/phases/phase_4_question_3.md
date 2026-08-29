# Phase 4: Question 3 - Unix Shell Scripting

## Objective
Create a Unix shell script (`question3/companies.sh`) that accepts a CSV URL as a command-line argument, downloads it, and processes S&P 500 company data.

## Tasks
1. Inspect the supplied CSV structure ("S&P 500 Companies - constituents.csv") to identify correct columns.
2. Implement argument validation to ensure a URL is provided (`$1`). Show usage message if missing.
3. Implement URL retrieval using `curl` or `wget` and explicitly handle network/download failures.
4. Process the CSV using standard Unix tools (e.g., `awk`, `sed`, `grep`, `sort`, `cut`). Skip the CSV header properly.
5. Extract required fields: Company Name, Location, Founding Year.
6. Sort the resulting records chronologically by Founding Year using `sort`.
7. Format and display readable output.
8. Test script execution and error conditions (missing URL, invalid URL, normal execution).
9. Make the script executable (`chmod +x question3/companies.sh`).
10. Git Commit: "Add Question 3 shell script".

## Validation
- Do not hard-code the dataset URL in the script.
- Ensure the header is not treated as a data record.
- Only standard Unix tools must be used.
- Script handles failures gracefully.
