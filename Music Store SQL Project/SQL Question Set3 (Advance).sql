-- Q1: Find how much amount spent by each customer on artists? Write a query to return customer name, artist name and total spent.

WITH best_selling_artist AS (
    SELECT TOP 1 artist.artist_id AS artist_id, artist.name AS artist_name, SUM(invoice_line.unit_price * invoice_line.quantity) AS total_sales
    FROM invoice_line
    JOIN track ON track.track_id = invoice_line.track_id
    JOIN album ON album.album_id = track.album_id
    JOIN artist ON artist.artist_id = album.artist_id
    GROUP BY artist.artist_id, artist.name
    ORDER BY total_sales DESC
 )
SELECT * FROM best_selling_artist


/* Q2: We want to find out the most popular music Genre for each country. We determine the most popular genre as the genre with the highest amount of purchases.
Write a query that returns each country along with the Top Genre. For the countries where the maximum number of purchases is shared return all Genres. */

WITH popular_genre AS (
    SELECT COUNT(invoice_line.quantity) AS purchases, customer.country, genre.name, genre.genre_id, ROW_NUMBER() OVER (PARTITION BY customer.country ORDER BY COUNT(invoice_line.quantity) DESC) AS RowNo
    FROM invoice_line
    JOIN invoice  ON invoice.invoice_id   = invoice_line.invoice_id
    JOIN customer ON customer.customer_id = invoice.customer_id
    JOIN track    ON track.track_id       = invoice_line.track_id
    JOIN genre    ON genre.genre_id       = track.genre_id
    GROUP BY customer.country, genre.name, genre.genre_id
)
SELECT * FROM popular_genre WHERE RowNo <= 1
ORDER BY country ASC, purchases DESC


/* Q3: Write a query that determines the customer that has spent the most on music for each country. Write a query that returns country along with the top customer and how much they spent.
For countries where the top amount spent is shared, provide all customers who spent this amount. */

SELECT customer.customer_id, first_name, last_name, billing_country, SUM(total) AS total_spending
FROM invoice
JOIN customer ON customer.customer_id = invoice.customer_id
GROUP BY customer.customer_id, first_name, last_name, billing_country
ORDER BY first_name, last_name DESC