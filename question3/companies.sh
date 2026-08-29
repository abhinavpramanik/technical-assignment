#!/usr/bin/env bash

# Question 3: Unix Shell Scripting
# Retrieves S&P 500 company data from a CSV URL, extracts specific fields, and sorts by founding year.

# Check if URL argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./companies.sh \"DATASET_URL\""
    exit 1
fi

DATASET_URL="$1"
TMP_FILE=$(mktemp)

# Retrieve the CSV dataset
# Use -s for silent mode, -f to fail on HTTP errors (e.g., 404)
if ! curl -s -f -o "$TMP_FILE" "$DATASET_URL"; then
    echo "Error: Failed to retrieve dataset from URL."
    rm -f "$TMP_FILE"
    exit 1
fi

# Check if file has content
if [ ! -s "$TMP_FILE" ]; then
    echo "Error: Retrieved dataset is empty."
    rm -f "$TMP_FILE"
    exit 1
fi

# Process the CSV data using awk
# We first parse the header to dynamically find the correct columns,
# then extract the data, format it with a pipe delimiter for reliable sorting,
# sort it by founding year, and format the output nicely.
awk '
BEGIN {
    # Try to handle CSV quotes using standard awk features where possible,
    # or rely on FPAT if running on gawk.
    FPAT = "([^,]+)|(\"[^\"]+\")"
    FS = ","
}
NR==1 {
    # Identify required column indices from the header
    for (i=1; i<=NF; i++) {
        col = $i
        gsub(/^"|"$/, "", col)
        col_lower = tolower(col)
        
        if (col_lower ~ /security|company|name/) name_col = i
        if (col_lower ~ /location|headquarters/) loc_col = i
        if (col_lower ~ /founded|year/) year_col = i
    }
}
NR>1 {
    # If columns were found, extract them; otherwise fallback to typical S&P 500 structure
    name = (name_col > 0) ? $name_col : $2
    loc = (loc_col > 0) ? $loc_col : $6
    year = (year_col > 0) ? $year_col : $9
    
    # Remove quotes
    gsub(/^"|"$/, "", name)
    gsub(/^"|"$/, "", loc)
    gsub(/^"|"$/, "", year)
    
    # Only process non-empty lines
    if (name != "") {
        # Handle missing years to keep them sorted at the end or properly aligned
        if (year == "" || year !~ /[0-9]{4}/) {
            year = "9999" # Sentinel value for sorting missing years at the end
            display_year = "Unknown"
        } else {
            # Extract just the first 4-digit year if there are multiple/text
            match(year, /[0-9]{4}/)
            display_year = substr(year, RSTART, RLENGTH)
            year = display_year
        }
        
        # Output delimiter separated format for sorting: SortKey|DisplayYear|Name|Location
        printf "%s|%s|%s|%s\n", year, display_year, name, loc
    }
}
' "$TMP_FILE" | sort -t'|' -k1,1n | awk -F'|' '
BEGIN {
    # Print the nicely formatted header
    printf "%-45s %-35s %s\n", "Company Name", "Location", "Founding Year"
    printf "------------------------------------------------------------------------------------------------\n"
}
{
    display_year = $2
    name = $3
    loc = $4
    
    # Truncate long strings to keep table formatting clean
    if (length(name) > 42) name = substr(name, 1, 39) "..."
    if (length(loc) > 32) loc = substr(loc, 1, 29) "..."
    
    printf "%-45s %-35s %s\n", name, loc, display_year
}
'

# Clean up
rm -f "$TMP_FILE"
