SELECT *
FROM ( --subquries start from here
  SELECT * 
  FROM job_postings_fact 
  WHERE job_id = 40-2

) AS subquries