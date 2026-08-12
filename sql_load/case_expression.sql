SELECT 
  COUNT(job_id) AS job_count,
 
  CASE
    WHEN job_location ='Anywhere' THEN 'Remote Working'
    WHEN job_location='Denver' THEN 'Colorado Country Based Working'
    ELSE 'Not Eligible for Remote Working'
  END AS job_location_prority
FROM job_postings_fact
WHERE
   job_title_short = 'Data Engineer'
GROUP BY job_location_prority

LIMIT 10