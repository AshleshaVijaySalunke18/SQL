SELECT DISTINCT  salary  FROM salaries;
SELECT DISTINCT  salary,from_date FROM salaries;

--que : WHAT UNIQUE  TITLES DO WE HAVE?
SELECT DISTINCT title FROM titles;

--que : WHAT UNIQUE  birth date are there?
SELECT COUNT(DISTINCT birth_date)
FROM employees;

--SORTHING DATA
--ORDER DATA 

SELECT first_name,last_name FROM employees
ORDER BY first_name,last_name DESC;

--using ex
SELECT first_name,last_name FROM employees
ORDER BY LENGTH (first_name)DESC;

--sort  employees  by age
SELECT * FROM employees
ORDER BY birth_date;

--SORT EMPLOYEES WHO'S NAME STARTS WITH A'K' BY HIRE_DATE
SELECT * FROM employees
WHERE  first_name ILIKE 'k%'
ORDER BY hire_date;

--group by
--SELECT dept_no, COUNT(emp_no)
--FROM dept_emp; LINE 1: SELECT dept_no, COUNT(emp_no)

--SELECT dept_no, emp_no
--FROM dept_emp
--GROUP BY dept_no;
--ERROR:  column "dept_emp.emp_no" must appear in the GROUP BY clause or be used in an aggregate function
--LINE 2: SELECT dept_no, emp_no
--1                        ^ 
SELECT dept_no, emp_no
FROM dept_emp
GROUP BY dept_no,emp_no
ORDER BY dept_no;
--2
SELECT dept_no,COUNT(emp_no)
FROM dept_emp
GROUP BY dept_no;

--to reduce of single recored
SELECT emp_no , salary  from_date
FROM salaries;

SELECT emp_no ,MAX (from_date)
FROM salaries
GROUP BY emp_no;

SELECT emp_no ,MAX (from_date)
FROM salaries
GROUP BY emp_no, from_date;

SELECT emp_no ,MAX (from_date),MAX(salary)
FROM salaries
GROUP BY emp_no, from_date;

--how many people  were hired on hire date
--DATABASE EMPLOYEES 
SELECT hire_date, COUNT(emp_no)as"amount"
FROM employees
GROUP  BY hire_date
ORDER BY "amount" DESC;

--show me all the emp , hired after 1991 and count the amount of position they've had
SELECT e.emp_no,
       COUNT(t.title) AS "amount of titles"
FROM employees AS e
JOIN titles AS t
  USING(emp_no)
WHERE EXTRACT(YEAR FROM e.hire_date) > 1991
GROUP BY e.emp_no
ORDER BY e.emp_no;

-- Show me all the employees that work in the department d005 development and the from and to date.
-- Database: Employees
SELECT e.emp_no, de.from_date, de.to_date
FROM employees AS e
JOIN dept_emp AS de USING(emp_no)
WHERE de.dept_no = 'd005'
GROUP BY e.emp_no, de.from_date, de.to_date
ORDER BY e.emp_no, de.to_date;

--simplified alternative
SELECT DISTINCT  e.emp_no,de.from_date,de.to_date
FROM employees  AS e
JOIN dept_emp AS de USING (emp_no)
WHERE de.dept_no='d005'
ORDER  BY e.emp_no, de.to_date;

-- Show employees hired after 1991 that have had more than 2 titles
SELECT e.emp_no,
       COUNT(t.title) AS "amount of titles"
FROM employees AS e
JOIN titles AS t USING (emp_no)
WHERE EXTRACT(YEAR FROM e.hire_date) > 1991
GROUP BY e.emp_no
HAVING COUNT(t.title) > 2
ORDER BY e.emp_no;

-- Show employees in department d005 who have had more than 15 raises
SELECT e.emp_no,
       COUNT(s.from_date) AS "amount of raises"
FROM employees AS e
JOIN salaries AS s USING (emp_no)
JOIN dept_emp AS de USING (emp_no)
WHERE de.dept_no = 'd005'
GROUP BY e.emp_no
HAVING COUNT(s.from_date) > 15
ORDER BY e.emp_no;

--- Show employees that have worked in multiple departments
SELECT e.emp_no,COUNT( de.dept_no) AS "worked for # department"
FROM employees AS e
JOIN dept_emp AS de USING (emp_no)
GROUP BY e.emp_no
HAVING COUNT( de.dept_no) > 1
ORDER BY e.emp_no;

-- Ordering grouped data
SELECT d.dept_name,
       COUNT(e.emp_no) AS "# of employees"
FROM employees AS e
INNER JOIN dept_emp AS de ON de.emp_no = e.emp_no
INNER JOIN departments AS d ON de.dept_no = d.dept_no
GROUP BY d.dept_name
ORDER BY d.dept_name;


-- Ordering grouped data deptment
SELECT d.dept_name,
       COUNT(e.emp_no) AS "# of employees"
FROM employees AS e
INNER JOIN dept_emp AS de ON de.emp_no = e.emp_no
INNER JOIN departments AS d ON de.dept_no = d.dept_no
GROUP BY d.dept_name
ORDER BY d.dept_name,COUNT (e.emp_no);

--

-- Ordering grouped data(ORDER BY COUNT(e.emp_no);)
SELECT d.dept_name,
       COUNT(e.emp_no) AS "# of employees"
FROM employees AS e
INNER JOIN dept_emp AS de ON de.emp_no = e.emp_no
INNER JOIN departments AS d ON de.dept_no = d.dept_no
GROUP BY d.dept_name
ORDER BY COUNT(e.emp_no);

--decending
SELECT d.dept_name,
       COUNT(e.emp_no) AS "# of employees"
FROM employees AS e
INNER JOIN dept_emp AS de ON de.emp_no = e.emp_no
INNER JOIN departments AS d ON de.dept_no = d.dept_no
GROUP BY d.dept_name
ORDER BY COUNT(e.emp_no)DESC;

--COMBINE THE GROUPING
--

