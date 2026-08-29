-- Question 2A
-- Count types of Acacia plants in the taxonomy table
SELECT COUNT(DISTINCT species) AS acacia_type_count
FROM taxonomy
WHERE species LIKE '%Acacia%';

-- Question 2B
-- Find wheat type with the longest DNA sequence
SELECT 
    t.species AS wheat_type, 
    r.length AS max_dna_sequence_length
FROM taxonomy t
JOIN rfamseq r ON t.ncbi_id = r.ncbi_id
WHERE t.species LIKE '%wheat%' OR t.species LIKE '%Triticum%'
ORDER BY r.length DESC
LIMIT 1;

-- Question 2C
-- Find families with maximum DNA sequence length > 1,000,000
-- Return page 9 with 15 results per page (OFFSET 120)
SELECT 
    f.rfam_id AS family_name, 
    f.rfam_acc AS family_accession, 
    MAX(r.length) AS max_sequence_length
FROM family f
JOIN full_region fr ON f.rfam_acc = fr.rfam_acc
JOIN rfamseq r ON fr.rfamseq_acc = r.rfamseq_acc
GROUP BY f.rfam_acc, f.rfam_id
HAVING max_sequence_length > 1000000
ORDER BY max_sequence_length DESC
LIMIT 15 OFFSET 120;
