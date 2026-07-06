CREATE TABLE job_posted_january as 
    select
        *
    from
        job_postings_fact
    where
        Extract(Month from job_posted_date) = 1;

CREATE TABLE job_posted_fabruray as 
    select
        *
    from
        job_postings_fact
    where
        Extract(Month from job_posted_date) = 2;

CREATE TABLE job_posted_march as 
    select
        *
    from
        job_postings_fact
    where
        Extract(Month from job_posted_date) = 3;

CREATE TABLE job_posted_april as 
    select
        *
    from
        job_postings_fact
    where
        Extract(Month from job_posted_date) = 4;

CREATE TABLE job_posted_may as 
    select
        *
    from
        job_postings_fact
    where
        Extract(Month from job_posted_date) = 5;


select * from job_posted_january;
select * from job_posted_fabruray;
select * from job_posted_march;
select * from job_posted_april;
select * from job_posted_may;
limit 10
