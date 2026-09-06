/*Q.2:which countries have the most Invoices. */
select COUNT(*),billing_country
from invoice
group by billing_country
order by billing_country desc


