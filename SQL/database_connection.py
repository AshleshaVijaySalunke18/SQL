# -*- coding: utf-8 -*-
"""
Created on Tue Oct  7 19:34:01 2025

@author: Ashlesha
"""
# pip install psycopg2
# Import the psycopg2 library to connect Python with PostgreSQL
import psycopg2
# Import extras module for advanced cursor types (like DictCursor)
import psycopg2.extras

# Database connection details
hostname = '127.0.0.1'     # Host where PostgreSQL is running (localhost)
database = 'data'          # Database name
username = 'postgres'      # PostgreSQL username
pwd = 'password'           # Password for the user
port_id = 5432             # Default PostgreSQL port

# Cursor and connection object placeholders
cur = None
conn = None

try:
    # Try to connect to PostgreSQL database
    conn = psycopg2.connect(
        host=hostname,
        dbname=database,
        user=username,
        password=pwd,  # corrected variable
        port=port_id
    )

    # Create a cursor that returns rows as dictionary-like objects
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    
    # Drop the 'emp' table if it already exists (to avoid duplication)
    cur.execute('DROP TABLE IF EXISTS emp')
    
    # -----------------------------------------------------------
    # SQL script to create a new table named 'emp'
    create_script = '''
    CREATE TABLE IF NOT EXISTS emp(
        id INT PRIMARY KEY,
        name VARCHAR(40) NOT NULL,
        salary INT,
        dept_id VARCHAR(30)
    )
    '''
    cur.execute(create_script)
    
    # -----------------------------------------------------------
    # SQL query for inserting values with placeholders (%s)
    insert_script = 'INSERT INTO emp (id, name, salary, dept_id) VALUES (%s, %s, %s, %s)'
    
    # List of tuples representing rows to insert
    insert_values = [
        (4, 'rk1', 12000, 'cse'),
        (5, 'rk2', 13000, 'cse'),
        (6, 'rk3', 14000, 'cse')
    ]
    
    # Execute insert query for each record in the list
    for record in insert_values:
        cur.execute(insert_script, record)
    
    # Retrieve all rows from the 'emp' table
    cur.execute('SELECT * FROM emp')
    
    # Fetch and print each record's name and salary
    for record in cur.fetchall():
        print(record['name'], record['salary'])
    
    # -----------------------------------------------------------
    # Update the salary for all employees by increasing it by 50%
    update_script = 'UPDATE emp SET salary = salary + (salary * 0.5)'
    cur.execute(update_script)

    # Commit all the changes to the database (important!)
    conn.commit()

# Handle any exception that occurs during connection or execution
except Exception as error:
    print("Error while connecting or executing SQL:", error)

finally:
    # Close the cursor if it was created
    if cur is not None:
        cur.close()
    # Close the database connection
    if conn is not None:
        conn.close()

