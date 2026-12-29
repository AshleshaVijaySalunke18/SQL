
SELECT * FROM actor;

SELECT first_name FROM actor;

SELECT first_name,last_name FROM actor;

SELECT last_name,first_name FROM actor;

SELECT first_name,last_name, email FROM customer;

SELECT * FROM customer
WHERE first_name LIKE 'J%';

SELECT COUNT (*) FROM customer
WHERE first_name LIKE 'J%' AND last_name LIKE 'S%';

SELECT * FROM customer
WHERE first_name ILIKE 'j%' AND last_name ILIKE 'j%';


SELECT * FROM customer
WHERE first_name ILIKE 'J%' AND last_name ILIKE 'S%';

SELECT * FROM customer 
WHERE first_name LIKE '%er%';

SELECT * FROM customer 
WHERE first_name LIKE '%her%';

SELECT * FROM customer 
WHERE first_name LIKE '_her%';

SELECT * FROM customer 
WHERE first_name NOT LIKE '_her%';

SELECT * FROM customer 
WHERE first_name LIKE 'A%'
ORDER BY last_name;


SELECT * FROM customer
WHERE first_name LIKE 'A%' AND last_name NOT LIKE 'B%'
ORDER BY last_name;

--HOW  MANY PAYMENT TRANSACTIONS  WERE GREATER THAN $5.00?
SELECT COUNT(amount) FROM payment 
WHERE amount >5;

-- HOW MANY ACTORS HAVE A FIRST NAME THAT STARTS WITH THE LETTER P?
SELECT COUNT(*) FROM actor
WHERE first_name LIKE'P%';

--HOW  MANY UNIQUE DISTRICTS ARE OUR CUSTOMERS  FROM?
SELECT COUNT( DISTINCT(district))
FROM address;

-- CHALLENGE 
--RETRIVE THE LIST OF NAMES FOR THOSE DISTINCT DISTRICTS FROM THE PREVIOUS QUESTION
SELECT DISTINCT(district) FROM address;

--HOW MANY  FILMS  HAVE A RATING OF R AND A REPLACEMENT COST BETWEEN $5 and $15?
SELECT  COUNT(*) FROM film
WHERE rating='R'
AND  replacement_cost BETWEEN 5 AND 15;

--HOW MANY FILMS HAVE THE WORD TRUMAN SOMEWHERE IN THE TITLES?
SELECT  COUNT(*)
FROM film
WHERE title LIKE '%Truman%';

--USED TO  MIN,MAX
SELECT MIN(replacement_cost)FROM film;
SELECT MAX(replacement_cost)FROM film;
--USED MIN ,MAX ONE LINE CODE
SELECT MAX(replacement_cost),MIN(replacement_cost)
FROM film;

SELECT * FROM payment;

SELECT customer_id,staff_id, SUM(amount) FROM payment
GROUP  BY staff_id, customer_id;

--changes all order of columns and same result 
SELECT staff_id, customer_id,SUM(amount) FROM payment
GROUP  BY staff_id, customer_id;

-- USED GROUP BY AND  ORDER BY only staff_id SUM
SELECT staff_id, customer_id,SUM(amount) FROM payment
GROUP  BY staff_id, customer_id
ORDER  BY staff_id;

-- USED GROUP BY AND  ORDER BY only staff_id  and customer_id SUM

SELECT staff_id, customer_id,SUM(amount) FROM payment
GROUP  BY staff_id, customer_id
ORDER  BY staff_id,customer_id;

--
SELECT staff_id, customer_id,SUM(amount) FROM payment
GROUP  BY staff_id, customer_id
ORDER  BY SUM(amount);

SELECT * FROM payment;

SELECT DATE(payment_date) FROM payment;

--amount spent datewise
SELECT DATE(payment_date),SUM(amount) FROM payment
GROUP BY DATE(payment_date);

SELECT DATE(payment_date),SUM(amount) FROM payment
GROUP BY DATE(payment_date)
ORDER BY SUM(amount);

SELECT DATE(payment_date),SUM(amount) FROM payment
GROUP BY DATE(payment_date)
ORDER BY SUM(amount)DESC;

SELECT staff_id, COUNT(amount)
FROM payment
GROUP BY staff_id;

SELECT rating, AVG(replacement_cost) AS avg_replacement_cost
FROM film
GROUP BY rating;

SELECT rating,
       ROUND(AVG(replacement_cost), 2) AS avg_replacement_cost
FROM film
GROUP BY rating;


SELECT customer_id, SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id
ORDER BY total_amount DESC
LIMIT 5;

