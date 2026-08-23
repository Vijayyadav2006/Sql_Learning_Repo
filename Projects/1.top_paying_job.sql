/*
Question: What are the top paying data analyst jobs?
-Identify the top 10 highest-paying Data Analyst role that are available in remote.
-Focuses on job postings with specified salaries (remove nulls.)
-why ? Highlights the top-paying opportunities for data Analyst, offering insights into employment trends and salary expectations in the field.
*/

SELECT 
    job_id,
    job_title_short,
    job_location,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id

WHERE 
    job_title_short LIKE '%Data Analyst%' AND 
    job_location LIKE '%Anywhere%' AND
    salary_year_avg IS NOT NULL

ORDER BY 
   salary_year_avg DESC
LIMIT 10;