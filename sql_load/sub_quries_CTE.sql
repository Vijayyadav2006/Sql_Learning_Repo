WITH january_job AS ( --CTE DEFINE HERE
    SELECT *
    FROM job_postings_fact 
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1 
    --WHERE EXTRACT(YEAR FROM job_posted_date) = 2020
)
SELECT *
FROM january_job