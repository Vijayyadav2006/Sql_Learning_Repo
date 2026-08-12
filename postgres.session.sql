WITH job_posting AS (
select company_id,
    
    COUNT(*) AS job_postings_count
FROM job_postings_fact
GROUP BY company_id
)

SELECT company_dim.name AS company_name,
job_posting.job_postings_count
FROM company_dim
LEFT JOIN job_posting ON job_posting.company_id = company_dim.company_id


