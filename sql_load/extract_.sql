SELECT
    count(job_id) AS Job_Count,
    EXTRACT(MONTH FROM job_posted_date) AS Month
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Scientist'
GROUP BY 
    Month
ORDER BY 
    job_Count DESC
