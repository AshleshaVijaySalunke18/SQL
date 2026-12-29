SELECT firstname, lastname FROM customers;

SELECT firstname, lastname FROM customers
WHERE state = 'OR' OR state = 'NY';

SELECT firstname, lastname FROM customers
WHERE state = 'OR' OR state = 'NY' AND gender='F';

SELECT COUNT(firstname) FROM customers
WHERE (state='OR'OR state='NY')AND gender='F';

SELECT first_name,last_name FROM employees
WHERE first_name='Mayumi' AND last_name='Schueller';

SELECT COUNT(firstName)
FROM customers
WHERE gender='F' and state='OR';


SELECT COUNT(income)
FROM customers
WHERE age > 44 AND income >= 100000;

SELECT COUNT (income)
FROM customers
WHERE age >=30 and age<=50 AND income <50000;

SELECT AVG (income)
FROM customers
WHERE age >20 and age<50 ;

SELECT state,gender FROM customers;

SELECT state,gender FROM customers
WHERE gender='F' AND state='OR';

SELECT state,gender FROM customers
WHERE gender='F' AND state='OR' OR state='NY';

SELECT state,gender
FROM customers;

SELECT state,gender
FROM customers
WHERE gender='F' AND state='OR';

SELECT state,gender
FROM customers
WHERE gender='F' AND state='OR'
   OR gender='F' AND state='NY';

SELECT state,gender
FROM customers;

SELECT state,gender
FROM customers
WHERE gender='F' AND (state =' OR' OR state = 'NY');




