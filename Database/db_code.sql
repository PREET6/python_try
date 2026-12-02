
-- =========================================
-- 1. CREATE DATABASE
-- =========================================

CREATE DATABASE IF NOT EXISTS company_practice;

USE company_practice;


-- =========================================
-- 2. CREATE DEPARTMENTS TABLE
-- =========================================

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);


-- =========================================
-- 3. CREATE EMPLOYEES TABLE
-- =========================================

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    department_id INT,
    joining_date DATE,
    city VARCHAR(50),
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);


-- =========================================
-- 4. CREATE CUSTOMERS TABLE
-- =========================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);


-- =========================================
-- 5. CREATE PRODUCTS TABLE
-- =========================================

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);


-- =========================================
-- 6. CREATE ORDERS TABLE
-- =========================================

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);


-- =========================================
-- 7. CREATE ORDER_ITEMS TABLE
-- =========================================

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);


-- =========================================
-- 8. INSERT DEPARTMENTS
-- =========================================

INSERT INTO departments
(department_name, location)
VALUES
('IT', 'Delhi'),
('HR', 'Mumbai'),
('Finance', 'Pune'),
('Marketing', 'Bangalore');


-- =========================================
-- 9. INSERT EMPLOYEES
-- =========================================

INSERT INTO employees
(employee_name, age, gender, salary, department_id, joining_date, city)
VALUES
('Rahul Sharma', 28, 'Male', 55000, 1, '2022-01-15', 'Delhi'),
('Priya Verma', 25, 'Female', 45000, 2, '2023-03-10', 'Mumbai'),
('Amit Kumar', 32, 'Male', 75000, 1, '2020-06-20', 'Delhi'),
('Neha Singh', 29, 'Female', 60000, 3, '2021-08-12', 'Pune'),
('Rohit Mehta', 35, 'Male', 85000, 4, '2019-04-05', 'Bangalore'),
('Anjali Patel', 27, 'Female', 50000, 2, '2022-11-18', 'Ahmedabad'),
('Vikram Rao', 31, 'Male', 70000, 3, '2020-09-25', 'Pune'),
('Sneha Gupta', 24, 'Female', 40000, 1, '2024-02-01', 'Delhi'),
('Karan Shah', 30, 'Male', 65000, 4, '2021-12-10', 'Mumbai'),
('Pooja Joshi', 26, 'Female', 48000, 2, '2023-07-15', 'Ahmedabad');


-- =========================================
-- 10. INSERT CUSTOMERS
-- =========================================

INSERT INTO customers
(customer_name, email, city, country)
VALUES
('Arjun Patel', 'arjun@gmail.com', 'Ahmedabad', 'India'),
('Simran Kaur', 'simran@gmail.com', 'Delhi', 'India'),
('David Smith', 'david@gmail.com', 'London', 'UK'),
('Meera Joshi', 'meera@gmail.com', 'Mumbai', 'India'),
('John Wilson', 'john@gmail.com', 'New York', 'USA'),
('Riya Shah', 'riya@gmail.com', 'Ahmedabad', 'India');


-- =========================================
-- 11. INSERT PRODUCTS
-- =========================================

INSERT INTO products
(product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 55000, 20),
('Mobile', 'Electronics', 25000, 50),
('Keyboard', 'Accessories', 1500, 100),
('Mouse', 'Accessories', 800, 120),
('Office Chair', 'Furniture', 7500, 15),
('Desk', 'Furniture', 12000, 10),
('Headphones', 'Electronics', 3000, 40);


-- =========================================
-- 12. INSERT ORDERS
-- =========================================

INSERT INTO orders
(customer_id, order_date, status)
VALUES
(1, '2024-01-10', 'Delivered'),
(2, '2024-01-12', 'Pending'),
(3, '2024-02-05', 'Delivered'),
(1, '2024-02-15', 'Delivered'),
(4, '2024-03-01', 'Cancelled'),
(5, '2024-03-10', 'Delivered'),
(6, '2024-03-15', 'Pending'),
(2, '2024-04-01', 'Delivered');


-- =========================================
-- 13. INSERT ORDER ITEMS
-- =========================================

INSERT INTO order_items
(order_id, product_id, quantity)
VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 5, 2),
(3, 4, 1),
(4, 7, 2),
(5, 6, 1),
(6, 1, 1),
(6, 2, 1),
(7, 3, 3),
(8, 4, 2),
(8, 5, 1);


-- =========================================
-- DATABASE CREATED SUCCESSFULLY
-- =========================================

SHOW TABLES;

