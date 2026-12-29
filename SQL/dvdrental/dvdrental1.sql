SELECT * FROM customer;

SELECT  customer_id FROM customer;

SELECT  customer_id,
CASE

END
FROM customer; 

SELECT  customer_id,
CASE
     WHEN(customer_id <= 100)THEN 'Premium'
	 WHEN (customer_id BETWEEN 100 and 200) THEN 'plus'
	 ELSE 'Normal'
END
FROM customer; 

SELECT  customer_id,
CASE
     WHEN(customer_id <= 100)THEN 'Premium'
	 WHEN (customer_id BETWEEN 100 and 200) THEN 'plus'
	 ELSE 'Normal'
END AS customer_class --add alias name
FROM customer; 

SELECT  customer_id,
CASE

END
FROM customer; 

SELECT  customer_id,
CASE
     WHEN(customer_id <= 100)THEN 'Premium'
	 WHEN (customer_id BETWEEN 100 and 200) THEN 'plus'
	 ELSE 'Normal'
END AS raffle_results
FROM customer;

SELECT * FROM film;

SELECT rental_rate
FROM film;

SELECT
CASE rental_rate
   WHEN 0.99 THEN 1
   else 0
 END
 FROM film;

SELECT
CASE rental_rate
   WHEN 0.99 THEN 1
   else 0
 END AS number_of_bargains
 FROM film;


 