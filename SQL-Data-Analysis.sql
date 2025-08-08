-- Step 1: Table create karo
CREATE TABLE sales_data (
    OrderDate DATE,
    CustomerName VARCHAR(50),
    Region VARCHAR(20),
    ProductCategory VARCHAR(50),
    ProductName VARCHAR(50),
    Quantity INT,
    UnitPrice NUMERIC(10,2),
    TotalSales NUMERIC(10,2),
    Discount NUMERIC(5,2)
);

-- Step 2: Data insert karo
INSERT INTO sales_data (OrderDate, CustomerName, Region, ProductCategory, ProductName, Quantity, UnitPrice, TotalSales, Discount)
VALUES
('2025-08-01', 'Amit Sharma', 'North', 'Electronics', 'Laptop', 2, 50000, 100000, 5.00),
('2025-08-02', 'Priya Verma', 'South', 'Clothing', 'T-Shirt', 5, 500, 2500, 0.00),
('2025-08-03', 'Ravi Singh', 'East', 'Clothing', 'Shirt', 10, 800, 8000, 10.00),
('2025-08-04', 'Sneha Gupta', 'West', 'Furniture', 'Office Chair', 3, 4000, 12000, 0.00),
('2025-08-05', 'Manish Patel', 'North', 'Electronics', 'Smartphone', 4, 20000, 80000, 2.50);

-- Step 3: Saara data dekho
SELECT * FROM sales_data;

-- Step 4: Filter example
SELECT * FROM sales_data
WHERE Region = 'North';

-- Step 5: Sorting example
SELECT * FROM sales_data
ORDER BY TotalSales DESC;

SELECT * FROM sales_data
WHERE ProductCategory = 'Electronics';

-- Quantity > 5 wale orders
SELECT * FROM sales_data
WHERE Quantity > 5;

-- Highest sales se lowest sales tak
SELECT * FROM sales_data
ORDER BY TotalSales DESC;

-- Sabse kam discount wale pehle
SELECT * FROM sales_data
ORDER BY Discount ASC;

-- Total sales amount
SELECT SUM(TotalSales) AS total_revenue
FROM sales_data;

-- Average discount
SELECT AVG(Discount) AS avg_discount
FROM sales_data;

-- Total orders by region
SELECT Region, COUNT(*) AS total_orders
FROM sales_data
GROUP BY Region;

-- Category wise total sales
SELECT ProductCategory, SUM(TotalSales) AS category_sales
FROM sales_data
GROUP BY ProductCategory
ORDER BY category_sales DESC;

-- Customer details table
CREATE TABLE customers (
    CustomerName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

-- Sample insert
INSERT INTO customers VALUES
('Amit Sharma', 'amit@example.com', '9876543210'),
('Priya Verma', 'priya@example.com', '9876501234'),
('Ravi Singh', 'ravi@example.com', '9876598765');

-- Inner join: Orders + Customer details
SELECT s.OrderDate, s.CustomerName, c.Email, s.ProductName, s.TotalSales
FROM sales_data s
INNER JOIN customers c
ON s.CustomerName = c.CustomerName;

-- Max sales wale order ka pura record
SELECT *
FROM sales_data
WHERE TotalSales = (SELECT MAX(TotalSales) FROM sales_data);


CREATE VIEW electronics_sales AS
SELECT * FROM sales_data
WHERE ProductCategory = 'Electronics';

CREATE INDEX idx_region ON sales_data(Region);







