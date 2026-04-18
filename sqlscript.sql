-- Create the Database
CREATE DATABASE EcommerceDB;

-- Use the Database
USE EcommerceDB;

-- Create the Table
CREATE TABLE Sales (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    product VARCHAR(50),
    quantity INT,
    price INT
);

-- Insert the 30 Records
INSERT INTO Sales (customer_id, customer_name, city, product, quantity, price) VALUES
(1,'Arjun','Pune','Mobile',1,20000),
(2,'Sneha','Mumbai','Laptop',1,60000),
(3,'Akash','Pune','Headphones',2,2000),
(4,'Ritu','Nagpur','Tablet',1,25000),
(5,'Meena','Mumbai','Mobile',2,20000),
(6,'Amit','Mumbai','Headphones',1,2000),
(7,'Suresh','Pune','Laptop',1,60000),
(8,'Priya','Nagpur','Mobile',1,20000),
(9,'Neha','Mumbai','Tablet',1,25000),
(10,'Rohan','Pune','Mobile',1,20000),
(11,'Karan','Nagpur','Headphones',3,2000),
(12,'Ishita','Mumbai','Laptop',1,60000),
(13,'Rahul','Pune','Tablet',2,25000),
(14,'Anjali','Mumbai','Mobile',1,20000),
(15,'Vijay','Nagpur','Laptop',1,60000),
(16,'Arjun','Pune','Headphones',1,2000),
(17,'Sneha','Mumbai','Mobile',1,20000),
(18,'Akash','Pune','Laptop',1,60000),
(19,'Ritu','Nagpur','Mobile',2,20000),
(20,'Meena','Mumbai','Headphones',2,2000);

-- Perform Analysis Tasks

-- Task 1: Display all purchase records
SELECT * FROM Sales;

-- Task 2: Calculate total spending per customer
SELECT customer_name, SUM(quantity * price) AS total_spent 
FROM Sales 
GROUP BY customer_name 
ORDER BY total_spent DESC;

-- Task 3: Identify most purchased product (by quantity)
SELECT product, SUM(quantity) AS total_quantity_sold 
FROM Sales 
GROUP BY product 
ORDER BY total_quantity_sold DESC 
LIMIT 1;

-- Task 4: Calculate city-wise revenue
SELECT city, SUM(quantity * price) AS total_revenue 
FROM Sales 
GROUP BY city 
ORDER BY total_revenue DESC;