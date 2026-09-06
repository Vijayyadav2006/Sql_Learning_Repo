/*
Q.5 Who is the best customer? The customer who has spent the most money will 
be declared the best customer. Write query that returns the 
person who has spent the most money.
*/

SELECT customer.customer_id,customer.first_name,customer.last_name,SUM(invoice.total) as Customer_spents
from customer
JOIN invoice ON customer.customer_id = invoice.customer_id
GROUP BY customer.customer_id 
ORDER BY Customer_spents DESC
LIMIT 10