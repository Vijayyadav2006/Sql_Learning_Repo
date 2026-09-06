/*Which city has the best customers? we would like to throw a promotionals music festivals in the city we 
made most money. write a  query that returns one city that has the highest sum of invoices totals  returns 
both the city name &sum of all invoices total*/
select SUM(total) as Sum_of_Total , billing_city
from invoice
group by billing_city 
order by Sum_of_Total DESC

