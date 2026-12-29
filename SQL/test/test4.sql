/*Q1. Table Creation 
Create a new table named movie_reviews to store customer feedback with the following 
columns: 
 review_id (Primary Key, serial type) 
 customer_id (integer) 
 film_id (integer) 
 review_text (text) 
 review_date (timestamp with time zone, default current_timestamp) 
Write the SQL command for the same. */
CREATE TABLE movie_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    film_id INTEGER NOT NULL,
    review_text TEXT,
    review_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

/*Q2. Adding and Deleting Columns 
You need to add a new column named rating (integer) to the movie_reviews table, and later 
decide to remove it. 
Write SQL queries to add and delete the column. */
ALTER TABLE movie_reviews
ADD COLUMN rating INTEGER;
ALTER TABLE movie_reviews
DROP COLUMN rating;


/*Q3. Importing and Exporting CSV 
Suppose you have a CSV file named new_films.csv with columns (title, release_year, 
language_id, rental_rate). 
Write SQL commands to: 
1. Import data into a new table named new_films. 
2. Export data from the film table into a CSV file named film_backup.csv. */



/*Q4. Distinct and Order By 
List all unique movie ratings from the film table in alphabetical order. 
Use DISTINCT and ORDER BY.*/ 
SELECT DISTINCT rating
FROM film
ORDER BY rating ASC;

/*Q5. Calculate Rental Duration 
From the rental table, find how long each movie was rented. 
Show: 
 rental_id 
 rental_date 
 return_date 
 number of days between rental and return as rental_days 
Hint: Use subtraction between return_date and rental_date to get the duration.*/ 
SELECT 
    rental_id,
    rental_date,
    return_date,
    (return_date - rental_date) AS rental_days
FROM rental;
SELECT 
    rental_id,
    rental_date,
    return_date,
    EXTRACT(DAY FROM (return_date - rental_date)) AS rental_days
FROM rental;

/*Q6. GROUP BY with Aggregate 
Find the total number of rentals per customer. 
Show columns: customer_id, total_rentals. 
Use GROUP BY and ORDER BY total_rentals DESC. */
SELECT 
    customer_id,
    COUNT(rental_id) AS total_rentals
FROM rental
GROUP BY customer_id
ORDER BY total_rentals DESC;

/*Q7. UNION Operation 
Write a query that lists: 
1. All customers from the city “London”, and 
2. All customers from the city “Berlin” 
as a single combined result (without duplicates). 
Use UNION. */

SELECT customer_id, first_name, last_name, city
FROM customer
WHERE city = 'London'

UNION

SELECT customer_id, first_name, last_name, city
FROM customer
WHERE city = 'Berlin';


/*Q8. Window Function — Ranking Films 
Find the top 5 films by rental rate using a window function to rank films. 
Show columns: film_id, title, rental_rate, and rank. 
Use RANK() OVER (ORDER BY rental_rate DESC).*/
SELECT film_id, title, rental_rate, rank
FROM (
    SELECT 
        film_id, 
        title, 
        rental_rate, 
        RANK() OVER (ORDER BY rental_rate DESC) AS rank
    FROM film
) AS ranked_films
WHERE rank <= 5;

/*Q9. Partition with Window Function 
Calculate the average rental rate per category, and for each film show: 
 film_id, title, category, rental_rate, 
 average rental rate for that category (AVG() OVER (PARTITION BY category)).*/ 
SELECT 
    f.film_id, 
    f.title, 
    c.name AS category, 
    f.rental_rate, 
    AVG(f.rental_rate) OVER (PARTITION BY c.name) AS avg_rental_rate_per_category
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id;


/*Q10. Combining GROUP BY and Window Function 
Find for each customer: 
 total amount they spent (SUM(amount)) 
 the overall rank of the customer by total spending 
Use GROUP BY customer_id and RANK() OVER (ORDER BY SUM(amount) DESC).*/
SELECT 
    r.customer_id, 
    SUM(p.amount) AS total_spent, 
    RANK() OVER (ORDER BY SUM(p.amount) DESC) AS spending_rank
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY r.customer_id;

