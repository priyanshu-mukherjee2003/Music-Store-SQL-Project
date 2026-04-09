-- Q1: Who is the Senior most Employee based on Job Title?

SELECT TOP 1 * FROM employee
ORDER BY levels DESC


-- Which Coumtries have the most Invoices?

SELECT COUNT(*) as C, billing_country
FROM invoice
GROUP BY billing_country
ORDER BY C DESC


-- What are the Top 3 Values of Total Invoice?

SELECT TOP 3 total FROM invoice
ORDER BY total DESC


/* Which City has the Best Customers? We would like to throw a promotional Music Festival in the city we made the most money. 
Write a query that returns one city that has the highest sum of invoice totals. Return both the City name & sum of all invoice totals. */

SELECT SUM(total) AS invoice_total, billing_city
FROM invoice
GROUP BY billing_city
ORDER BY invoice_total DESC


-- Who is the Best Customer? The Customer who has spent the most money will be deaclared the best customer. Write a query that returns the person who has spent the most Money.

SELECT TOP 1 customer.customer_id, SUM(invoice.total) AS total
FROM customer
JOIN invoice ON customer.customer_id = invoice.customer_id
GROUP BY customer.customer_id
ORDER BY total DESC
