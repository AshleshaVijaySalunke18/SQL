--Q1.Display the names and salaries of all employees. --
SELECT emp_name, salary
FROM Employees;

--Q.2List all shops located on floor number2 --
SELECT  floor_no, shop_name
FROM shops
WHERE floor_no =2;

--Q.3  . Find the total number of customers in the mall.
SELECT COUNT(*) total_number
FROM customers ;

--Q.4 Show employees who earn a salary greater than 30,000. 
SELECT emp_name, designation,salary
FROM  Employees
WHERE salary > 30000;

--Q.5 Find the minimum and maximum price of products.
SELECT 
   MIN(price) AS min_price,
   MAX(price) AS max_price
FROM Products;

--Q.6  Show the details of products that cost more than 1,000 and less than 50,000. 
SELECT *
FROM Products
WHERE price > 1000 AND price < 50000;

--Q.7 Find the average salary of employees.
SELECT AVG(salary) AS avg_salary
FROM Employees;

--Q.8 List all customers whose gender is either 'Male' OR 'Female'. 
SELECT cust_id, cust_name, gender
FROM Customers
WHERE gender = 'Male' OR gender = 'Female';

--Q.9 Show products that belong to the Electronics category but cost less than 30,000. 
SELECT product_id, product_name, category, price
FROM Products
WHERE category = 'Electronics' AND price < 30000;

--Q.10 Show products that are in Electronics OR Clothing 
--category AND have price greater than 1,000. 
SELECT product_id, product_name, category, price
FROM Products
WHERE (category = 'Electronics' OR category = 'Clothing')
  AND price > 1000;
