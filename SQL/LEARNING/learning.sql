---23/9/2025-------
---------CREATE TABLE-----------
CREATE TABLE account(
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(50) NOT NULL,
  email VARCHAR(250) UNIQUE NOT NULL,
  created_on TIMESTAMP NOT NULL,
  last_login TIMESTAMP
);

CREATE TABLE job(
  job_id SERIAL PRIMARY KEY,
  job_name VARCHAR(200) UNIQUE NOT NULL
);

CREATE TABLE account_job(
  user_id INTEGER REFERENCES account(user_id),
  job_id INTEGER REFERENCES job(job_id),
  hire_date TIMESTAMP   
);

-----------INSERT-------------
SELECT * FROM account;
INSERT INTO account(username,password,email,created_on)
VALUES
('Jose','password','jose@mail.com',CURRENT_TIMESTAMP);

SELECT * FROM account;

INSERT INTO job(job_name)
VALUES('Astronaut');
SELECT * FROM job;

INSERT INTO job(job_name)
VALUES
('President');
SELECT * FROM job;

INSERT INTO account_job (user_id, job_id, hire_date)
VALUES (1, 1, CURRENT_TIMESTAMP);


-----UPDATE------
SELECT * FROM account;

UPDATE account
SET last_login=CURRENT_TIMESTAMP;
SELECT * FROM account;

UPDATE account
SET last_login=created_on;
SELECT * FROM account;

SELECT * FROM account_job;

UPDATE account_job
SET hire_date = account.created_on
FROM account
WHERE account_job.user_id = account.user_id;

SELECT * FROM account_job;
SELECT * FROM account;

UPDATE account
SET last_login=CURRENT_TIMESTAMP
RETURNING email,created_on,last_login;

------Delete-----
SELECT * FROM job;

INSERT INTO job(job_name)
VALUES('Cowboy');
SELECT * FROM job;

DELETE  FROM job
WHERE job_name='Cowboy'
RETURNING job_id,job_name;
SELECT * FROM job;

---ALTER---

CREATE TABLE information(
  info_id SERIAL PRIMARY KEY,
  title VARCHAR(500) NOT NULL,
  person varchar(50) NOT NULL UNIQUE
);

SELECT * FROM information;

ALTER TABLE information
RENAME TO new_info;
SELECT * FROM information;
SELECT * FROM new_info;

ALTER TABLE new_info
RENAME COLUMN person TO people;
SELECT * FROM new_info;

INSERT INTO new_info(title)
VALUES('some new title');

ALTER TABLE new_info
ALTER COLUMN people DROP NOT NULL;

INSERT INTO new_info(title)
VALUES('some new title');
SELECT * FROM new_info;

--- DROP ---

SELECT * FROM new_info;

ALTER TABLE new_info
DROP COLUMN people;
SELECT * FROM new_info;

--column "people" of relation "new_info" does not exist 
ALTER TABLE new_info
DROP COLUMN people;

-- column "people" of relation "new_info" does not exist, skipping
--ALTER TABLE
--Query returned successfully
Query returned successfully 
ALTER TABLE new_info
DROP COLUMN IF EXISTS people;

---- CHECK----
CREATE TABLE employees (
  emp_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  birthdate DATE NOT NULL CHECK (birthdate > '1900-01-01'),
  hire_date DATE NOT NULL CHECK (hire_date > birthdate),
  salary INTEGER NOT NULL CHECK (salary > 0)
);

INSERT INTO employees (
  first_name,
  last_name,
  birthdate,
  hire_date,
  salary
)
VALUES ('Jose', 'Portilla', '1980-11-03', '2020-01-01', 50000);

-- ERROR:  new row for relation "employees" violates check constraint "employees_salary_check"
--Failing row contains (3, sammy, smith, 1980-11-03, 2020-01-01, -100). 
INSERT INTO employees (
  first_name,
  last_name,
  birthdate,
  hire_date,
  salary
)
VALUES ('sammy', 'smith', '1980-11-03', '2020-01-01', -100);

INSERT INTO employees (
  first_name,
  last_name,
  birthdate,
  hire_date,
  salary
)
VALUES ('sammy', 'smith', '1980-11-03', '2020-01-01', 100);

SELECT * FROM employees;

