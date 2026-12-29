--  List the first 5 films alphabetically by title. 
SELECT title
FROM film
ORDER BY title ASC
LIMIT 5;

--  Display the 5 most recent rentals (by rental_date). 
SELECT rental_id,rental_date,inventory_id,customer_id
FROM rental
ORDER BY rental_date DESC LIMIT 5;

--  Show the top 3 longest movies by length. 
SELECT title,length
FROM film ORDER BY length DESC LIMIT 3;

--  List all films along with their category name. 
SELECT f.title, c.name AS category
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
ORDER BY f.title;

--  Show all actors who acted in the film "ACADEMY DINOSAUR".
SELECT * 
FROM film_actor
WHERE film_id = (
    SELECT film_id FROM film WHERE title = 'ACADEMY DINOSAUR'
);
--  Display the customer names and the titles of films they rented.
SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
ORDER BY c.last_name, c.first_name, f.title;

--  Get the store address where staff member "Mike Hillyer" works. 
SELECT s.first_name, s.last_name, a.address
FROM staff s
JOIN store st ON s.store_id = st.store_id
JOIN address a ON st.address_id = a.address_id
WHERE s.first_name = 'Mike' AND s.last_name = 'Hillyer';

--  Find the total number of films in the database. 
SELECT COUNT(*) AS total_films
FROM film;
--  Count how many films each rating category has. 
SELECT rating,COUNT(*) AS film_count
FROM film
GROUP  BY  rating
ORDER BY film_count DESC;
--  Find the total number of rentals made by customer ID = 1. 
SELECT COUNT(*) AS total_rentals
FROM rental
WHERE  customer_ID = 1;
--  Show the average rental rate of all films.
SELECT AVG(rental_rate)AS avarage_rental_rate
FROM film;

--List the film titles and the names of the actors who acted in them, but only for films rated "PG 13". 
SELECT f.title, a.first_name, a.last_name
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.rating = 'PG-13'
ORDER BY f.title, a.last_name, a.first_name;

--  Show the customer name and the film titles they rented in July 2005. 
SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE r.rental_date BETWEEN '2005-07-01' AND '2005-07-31'
ORDER BY c.last_name, c.first_name, f.title;

--  Retrieve the film titles and their category names, but only for categories "Action" and "Comedy". 
SELECT f.title, c.name AS category
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name IN ('Action', 'Comedy')
ORDER BY c.name, f.title;

--  Display the staff name and the total number of rentals each staff member processed. 
SELECT s.first_name, s.last_name, COUNT(r.rental_id) AS total_rentals
FROM staff s
JOIN rental r ON s.staff_id = r.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY total_rentals DESC;

--  Find all customers from Canada who rented a film. Show customer name and film title. 
SELECT DISTINCT c.first_name, c.last_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE co.country = 'Canada'
ORDER BY c.last_name, f.title;

--  Create a table film_reviews with the following columns: 
      -- review_id (Primary Key, auto-increment) 
      -- film_id (Foreign Key → film(film_id)) 
      -- customer_id (Foreign Key → customer(customer_id)) 
      -- review_text (VARCHAR(500)) 
      -- review_date (TIMESTAMP, default current time). 

CREATE TABLE film_reviews (
    review_id SERIAL PRIMARY KEY,                     
    film_id INT NOT NULL REFERENCES film(film_id),  
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    review_text VARCHAR(500) NOT NULL,               
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP  
);



--  Create a table top_customers to store customers who spent more than $200, with: 
     -- customer_id (Primary Key, FK → customer) 
     -- first_name, last_name 
     -- total_spent (DECIMAL(10,2)).
