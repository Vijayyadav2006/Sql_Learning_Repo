/*
 Question : what skills are required for the top_paying data analyst job?
 -use the top 10 highest-paying Data Analyst job from first query
 -Add the specified skills required for these role
 -why? It provides a detailed look at which high-paying jobs demand certain_skills ,
 helping job seekers understand which skills to develop that align with top salaries
 */
WITH High_salaries_jobs AS (
    SELECT job_id,
        job_title_short,
        job_location,
        salary_year_avg,
        job_posted_date,
        name AS company_name
    FROM job_postings_fact
        LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE job_title_short LIKE '%Data Analyst%'
        AND job_location LIKE '%Anywhere%'
        AND salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)
SELECT High_salaries_jobs.*,
    skills
FROM High_salaries_jobs
    INNER JOIN skills_job_dim ON High_salaries_jobs.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY salary_year_avg DESC
LIMIT 10
    /*
     The analysis of top-paying Data Analyst roles shows that higher-paying positions
      increasingly combine traditional analytics skills such as SQL and Python with cloud
       and big-data technologies such as AWS, Azure, PySpark and Databricks. 
       This suggests that developing a strong analytics foundation and gradually 
       adding cloud and big-data capabilities can help analysts move toward higher-value roles.
       
       "job_id","job_title_short","job_location","salary_year_avg","job_posted_date","company_name","skills"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","sql"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","python"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","r"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","azure"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","databricks"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","aws"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","pandas"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","pyspark"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","jupyter"
552322,"Data Analyst","Anywhere","255829.5","2023-06-18 16:03:12","AT&T","excel"

       */