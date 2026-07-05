/*SELECT '2006-03-12' :: DATE,
'123' :: INTEGER,
'true' :: BOOLEAN,
'3.14' :: REAL;
*/

SELECT 
    job_title_short as job_title,
    job_location AS Location,
    /*job_posted_date AT TIME ZONE 'UTC'AT TIME ZONE 'EST'*/
    EXTRACT(YEAR FROM job_posted_date) as Year,
    EXTRACT(MONTH FROM job_posted_date) as Month,
    EXTRACT(DAY FROM job_posted_date) as Day
FROM 
    job_postings_fact
LIMIT 5