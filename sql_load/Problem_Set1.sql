SELECT
    job_schedule_type,
    AVG(salary_year_avg) AS avg_yearly_salary,
    AVG(salary_hour_avg) AS avg_hourly_salary,
    EXTRACT(YEAR FROM job_posted_date) AS year,
    EXTRACT(MONTH FROM job_posted_date) AS month
FROM job_postings_fact
WHERE job_posted_date > DATE '2023-03-12'
GROUP BY job_schedule_type,
        EXTRACT(YEAR FROM job_posted_date),
        EXTRACT(MONTH FROM job_posted_date)
ORDER BY year, month;