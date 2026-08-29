# Phase 3: Question 2 - SQL and Database

## Objective
Write three SQL queries (`question2/queries.sql`) against the public Rfam MySQL database.

## Tasks
1. Connect to and explore the Rfam database using `SHOW TABLES` and `DESCRIBE` on tables like `taxonomy`, `rfamseq`, `family`.
2. **Query 2A**: Count types of Acacia plants.
   - Filter `taxonomy` for Acacia.
   - Return a single count with a meaningful alias.
3. **Query 2B**: Find the wheat type with the longest DNA sequence.
   - Join `rfamseq` and `taxonomy` based on confirmed schema relationships.
   - Filter for wheat, find max sequence length, and return wheat type + length.
4. **Query 2C**: Find families with maximum DNA sequence length > 1,000,000 (Paginated).
   - Group by family to find the max DNA sequence length.
   - Filter > 1,000,000.
   - Sort descending by maximum sequence length.
   - Apply pagination: Return page 9 (15 results/page), which translates to `LIMIT 15 OFFSET 120`.
   - Return family accession, family name, and max sequence length.
5. Test all queries against the public database to ensure they return the expected shape of data.
6. Add comments explaining complex logic in `queries.sql`.
7. Git Commit: "Add Question 2 SQL queries" and "Test and refine Rfam queries".

## Validation
- Verify correct joins based on actual schema exploration, not assumptions.
- Ensure correct offset calculation for pagination.
- Ensure queries are properly formatted and valid SQL.
