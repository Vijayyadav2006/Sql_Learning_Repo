# Introduction
In this project, I analyzed Data Analyst job postings to identify the skills required for the top 10 highest-paying Data Analyst positions. I first identified the highest-paying Data Analyst jobs and then analyzed the skills associated with those roles to understand which technical skills are most commonly required.

The main goal of this project is to understand the relationship between high-paying Data Analyst roles and the skills demanded by employers. This analysis provides valuable insights into which skills job seekers should focus on when preparing for higher-paying opportunities in the Data Analytics field.
Checkout there [/Projects](/Projects)
# Background
I created this project to better understand the Data Analyst job market and identify the skills that are most relevant to high-paying opportunities.

Rather than simply looking at the most common skills across all Data Analyst jobs, I focused specifically on the top 10 highest-paying positions. This allowed me to investigate whether certain technical skills are frequently requested in high-paying roles.
# Tools I Used

- **PostgreSQL** – Used to query and analyze the job-posting dataset.
- **SQL** – Used for filtering, joining tables, aggregating data, and extracting insights.
- **CTEs (Common Table Expressions)** – Used to organize complex queries and identify the top-paying jobs.
- **JOINs** – Used to connect job postings with their associated skills.
- **GROUP BY & COUNT** – Used to measure how frequently each skill appears.
- **GitHub** – Used to document and showcase the project.
# The Analysis
1. Identifying the Top-Paying Data Analyst Jobs

I started by filtering the dataset for Data Analyst positions and sorting the jobs based on their yearly salary. From this analysis, I selected the top 10 highest-paying Data Analyst jobs.

This provided the foundation for the rest of the analysis.

2. Finding the Skills Required

After identifying the top-paying jobs, I connected these job postings with the skills associated with each position.

This allowed me to determine which technical skills employers are requesting for these high-paying roles.

3. Analyzing Skill Demand

I then counted how frequently each skill appeared across the top 10 jobs.

This helped identify the skills that are most commonly requested among high-paying Data Analyst positions.

4. Comparing Skills With Salary

Finally, I compared the required skills with the salary information to understand which skills frequently appear in high-paying Data Analyst opportunities.

```sql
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
    
```

![Top Paying Jobs](assets/image.png)

# What I Learned 
 - How to identify the highest-paying jobs using SQL.
- How to use CTEs to break complex analysis into manageable steps.
- How to use JOINs to combine job and skill information from different tables.
- How to use aggregation functions such as COUNT() to measure  skill demand.
- How to transform raw job-posting data into meaningful insights.
- How to analyze the relationship between skills and salary.
Most importantly, I learned how SQL can be used to answer real-world career and business questions, rather than just retrieving data.
# Conclusion

This project provided an overview of the skills required for the highest-paying Data Analyst positions. By focusing on the top 10 highest-paying jobs, I was able to identify the technical skills that employers commonly request for these opportunities.