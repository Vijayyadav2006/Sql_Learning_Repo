SELECT job_title_short,
    company_id,
    job_location
FROM job_january

UNION --    TWO SELECT statements are combined into one result set, eliminating duplicate rows.
UNION ALL --    TWO SELECT statements are combined into one result set, including duplicate rows.
SELECT job_title_short,
    company_id,
    job_location
FROM February



