USE freshmart;

-- Category Table
CREATE TABLE IF NOT EXISTS Category ( 
    c_id INT AUTO_INCREMENT PRIMARY KEY,
    c_name VARCHAR(50) 
);

-- Products Table
CREATE TABLE IF NOT EXISTS Products (
    p_id INT AUTO_INCREMENT PRIMARY KEY,
    p_name VARCHAR(50),
    price INT,
    MDate DATE,
    ExpiryDate DATE, 
    c_id INT,
    StockCount INT,
    FOREIGN KEY (c_id) REFERENCES Category(c_id)
);

-- Sales Table 
CREATE TABLE IF NOT EXISTS SalesTransactions (
    s_id INT AUTO_INCREMENT PRIMARY KEY,
    p_id INT,
    quantity INT,
    sale_date DATE DEFAULT(CURRENT_DATE()),
    FOREIGN KEY (p_id) REFERENCES Products(p_id)
);

-- Insert Categories
INSERT INTO Category (c_name) 
VALUES ('Groceries'), ('Fruits'), ('Meat'), ('Dairy'), ('Personal Care');

-- Insert Products
INSERT INTO Products (p_name, price, MDate, ExpiryDate, c_id, StockCount) VALUES 
('Apples',100,'2026-03-01','2026-03-10',2,10),
('Banana',100,'2026-03-01','2026-04-10',2,10),
('Dhall',150,'2026-03-01','2027-04-10',1,10),
('Chicken_Masala',310,'2026-03-01','2027-04-10',1,10),
('Chicken',250,'2026-03-01','2026-04-10',3,10),
('Fish',200,'2026-03-01','2026-04-10',3,10),
('Milk',100,'2026-04-08','2026-04-15',4,10),
('Bread',100,'2026-04-08','2026-04-15',4,50),
('FaceWash',100,'2026-03-01','2027-04-10',5,50),
('Soap',100,'2026-03-01','2027-04-10',5,100);

-- Insert Sales
INSERT INTO SalesTransactions (p_id, quantity) VALUES 
(1,10),(2,10),(3,10),(4,10),(5,10),
(6,10),(7,10),(8,10),(10,10);

-- View Tables
SELECT * FROM Category;
SELECT * FROM Products;
SELECT * FROM SalesTransactions;

-- Expiring Soon
SELECT *
FROM Products
WHERE StockCount >= 50
AND ExpiryDate BETWEEN CURRENT_DATE() 
AND DATE_ADD(CURRENT_DATE(), INTERVAL 7 DAY);

-- Dead Stock 
SELECT p.*
FROM Products p
LEFT JOIN SalesTransactions s 
ON p.p_id = s.p_id 
AND s.sale_date >= DATE_SUB(CURDATE(), INTERVAL 2 MONTH)
WHERE s.p_id IS NULL;

--Revenue Contribution
SELECT c.c_name, SUM(p.price * s.quantity) AS total_revenue
FROM SalesTransactions s
JOIN Products p ON s.p_id = p.p_id
JOIN Category c ON p.c_id = c.c_id
WHERE s.sale_date >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
GROUP BY c.c_name
ORDER BY total_revenue DESC;
