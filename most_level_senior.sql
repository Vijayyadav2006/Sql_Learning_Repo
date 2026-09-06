/*Q.1 who is the senior most employee based on job title*/
select employee_id,
title,
levels
from employee
order by levels desc
limit 1
