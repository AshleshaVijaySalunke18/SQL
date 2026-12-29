-- ======================================
-- 1. Create Shops Table
-- ======================================
CREATE TABLE Shops (
    shop_id INT PRIMARY KEY,
    shop_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),         -- e.g., Clothing, Electronics, Food
    floor_no INT,
    owner_name VARCHAR(100)
);

-- Sample Data
INSERT INTO Shops VALUES
(1, 'Trendy Wear', 'Clothing', 1, 'Rajesh Mehta'),
(2, 'Gadget World', 'Electronics', 2, 'Anita Sharma'),
(3, 'Foodies Hub', 'Food Court', 3, 'Suresh Gupta'),
(4, 'Book Nest', 'Books', 1, 'Kavita Joshi'),
(5, 'Shoe Mart', 'Footwear', 2, 'Manoj Desai');


-- ======================================
-- 2. Create Employees Table
-- ======================================
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    shop_id INT,
    FOREIGN KEY (shop_id) REFERENCES Shops(shop_id)
);

-- Sample Data
INSERT INTO Employees VALUES
(101, 'Amit Kumar', 'Manager', 45000, 1),
(102, 'Priya Nair', 'Salesperson', 25000, 1),
(103, 'Vikram Singh', 'Technician', 30000, 2),
(104, 'Rina Das', 'Cashier', 22000, 3),
(105, 'Sunil Patil', 'Salesperson', 24000, 4),
(106, 'Anjali Verma', 'Manager', 40000, 5);


-- ======================================
-- 3. Create Customers Table
-- ======================================
CREATE TABLE Customers (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    contact_no VARCHAR(15),
    email VARCHAR(100)
);

-- Sample Data
INSERT INTO Customers VALUES
(201, 'Neha Sharma', 'Female', '9876543210', 'neha@gmail.com'),
(202, 'Arjun Patel', 'Male', '9123456789', 'arjun@yahoo.com'),
(203, 'Sneha Iyer', 'Female', '9988776655', 'sneha@hotmail.com'),
(204, 'Rohit Agarwal', 'Male', '9765432101', 'rohit@gmail.com'),
(205, 'Pooja Rao', 'Female', '9001122334', 'pooja@gmail.com');


-- ======================================
-- 4. Create Products Table
-- ======================================
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    shop_id INT,
    FOREIGN KEY (shop_id) REFERENCES Shops(shop_id)
);

-- Sample Data
INSERT INTO Products VALUES
(301, 'T-Shirt', 'Clothing', 799.00, 1),
(302, 'Laptop', 'Electronics', 55000.00, 2),
(303, 'Pizza', 'Food', 299.00, 3),
(304, 'Novel Book', 'Books', 499.00, 4),
(305, 'Sneakers', 'Footwear', 1999.00, 5),
(306, 'Smartphone', 'Electronics', 25000.00, 2);


-- ======================================
-- 5. Create Transactions Table
-- ======================================
CREATE TABLE Transactions (
    trans_id INT PRIMARY KEY,
    cust_id INT,
    product_id INT,
    quantity INT,
    purchase_date DATE,
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Sample Data
INSERT INTO Transactions VALUES
(401, 201, 301, 2, '2025-09-01'),
(402, 202, 302, 1, '2025-09-02'),
(403, 203, 303, 3, '2025-09-02'),
(404, 204, 304, 2, '2025-09-03'),
(405, 205, 305, 1, '2025-09-04'),
(406, 201, 306, 1, '2025-09-05');
