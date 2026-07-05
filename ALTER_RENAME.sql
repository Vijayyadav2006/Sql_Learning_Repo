ALTER TABLE job_applied
RENAME COLUMN status TO job_status;

select *
from job_applied;