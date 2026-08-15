/*
Find the count of the number of remote job postings per skill
 - Display the top 5 skills by their demand in remote job
 -Include skill ID,name, and count of postings requiring the skill
 */

WITH Skills_remote AS (
 SELECT skill_id,
        
        --job_postings.job_id,
        --job_postings.job_work_from_home,
        COUNT(*) AS skill_count
FROM
     skills_job_dim as skill_job
INNER JOIN job_postings_fact as job_postings ON job_postings.job_id =skill_job.job_id
WHERE
    job_postings.job_work_from_home = 'True'
GROUP BY
      skill_id
)

SELECT Skills.skill_id,
        
        Skill_count
FROM Skills_remote
INNER JOIN skills_dim as Skills ON Skills.skill_id = Skills_remote.skill_id