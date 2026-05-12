-- Create Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    order_date DATE,
    payment_mode VARCHAR(50),
    status VARCHAR(50)
);

-- Insert 30 Records
INSERT INTO orders VALUES
(1, 'Amit Sharma', 'Pune', 'iPhone 15', 'Electronics', 75000, 1, '2026-05-01', 'UPI', 'Delivered'),

(2, 'Neha Patil', 'Mumbai', 'T-Shirt', 'Clothing', 1200, 3, '2026-05-02', 'Cash', 'Pending'),

(3, 'Akash More', 'Pune', 'Samsung Phone', 'Electronics', 25000, 2, '2026-05-03', 'Card', 'Delivered'),

(4, 'Riya Jain', 'Delhi', 'Laptop', 'Electronics', 55000, 1, '2026-05-04', 'UPI', 'Shipped'),

(5, 'Arjun Singh', 'Pune', 'Jeans', 'Clothing', 2500, 4, '2026-05-05', 'UPI', 'Delivered'),

(6, 'Anjali Verma', 'Nagpur', 'Washing Machine', 'Electronics', 32000, 1, '2026-05-06', 'Card', 'Delivered'),

(7, 'Rahul Joshi', 'Pune', 'Shoes', 'Footwear', 3500, 2, '2026-05-07', 'Cash', 'Pending'),

(8, 'Sneha Kulkarni', 'Mumbai', 'OnePlus Phone', 'Electronics', 42000, 1, '2026-05-08', 'UPI', 'Delivered'),

(9, 'Aarti Deshmukh', 'Pune', 'Saree', 'Clothing', 5000, 2, '2026-05-09', 'Card', 'Shipped'),

(10, 'Karan Mehta', 'Delhi', 'Headphones', 'Electronics', 4500, 3, '2026-05-10', 'UPI', 'Delivered'),

(11, 'Ajay Patil', 'Pune', 'Gaming Laptop', 'Electronics', 95000, 1, '2026-05-11', 'Card', 'Delivered'),

(12, 'Priya Sharma', 'Nashik', 'Kurti', 'Clothing', 1800, 5, '2026-05-12', 'Cash', 'Pending'),

(13, 'Rohit Pawar', 'Pune', 'Refrigerator', 'Electronics', 40000, 1, '2026-05-13', 'UPI', 'Delivered'),

(14, 'Ankita Roy', 'Mumbai', 'Phone Cover', 'Accessories', 800, 4, '2026-05-14', 'Card', 'Shipped'),

(15, 'Vikas Gupta', 'Delhi', 'Tablet', 'Electronics', 22000, 2, '2026-05-15', 'UPI', 'Delivered'),

(16, 'Ashwini Kale', 'Pune', 'Smart Watch', 'Electronics', 7000, 2, '2026-05-16', 'Cash', 'Delivered'),

(17, 'Manish Yadav', 'Nagpur', 'Formal Shirt', 'Clothing', 2000, 3, '2026-05-17', 'UPI', 'Pending'),

(18, 'Aman Kapoor', 'Pune', 'Realme Phone', 'Electronics', 18000, 1, '2026-05-18', 'Card', 'Delivered'),

(19, 'Pooja Nair', 'Mumbai', 'Mixer Grinder', 'Home Appliances', 6000, 1, '2026-05-19', 'UPI', 'Delivered'),

(20, 'Aniket More', 'Pune', 'Bluetooth Speaker', 'Electronics', 3500, 2, '2026-05-20', 'Cash', 'Shipped'),

(21, 'Harshada Patil', 'Kolhapur', 'Handbag', 'Accessories', 2500, 3, '2026-05-21', 'UPI', 'Delivered'),

(22, 'Abhishek Jain', 'Pune', 'Dell Laptop', 'Electronics', 65000, 1, '2026-05-22', 'Card', 'Delivered'),

(23, 'Sakshi More', 'Mumbai', 'Heels', 'Footwear', 2800, 2, '2026-05-23', 'UPI', 'Pending'),

(24, 'Akshay Kumar', 'Pune', 'Oppo Phone', 'Electronics', 21000, 1, '2026-05-24', 'Cash', 'Delivered'),

(25, 'Tanvi Shah', 'Delhi', 'Dress', 'Clothing', 3200, 2, '2026-05-25', 'Card', 'Shipped'),

(26, 'Amol Shinde', 'Pune', 'Air Conditioner', 'Electronics', 48000, 1, '2026-05-26', 'UPI', 'Delivered'),

(27, 'Rutuja Patil', 'Nashik', 'Sandals', 'Footwear', 1500, 4, '2026-05-27', 'Cash', 'Delivered'),

(28, 'Aryan Mishra', 'Pune', 'Vivo Phone', 'Electronics', 27000, 1, '2026-05-28', 'Card', 'Pending'),

(29, 'Deepika Sen', 'Mumbai', 'Microwave Oven', 'Electronics', 12000, 1, '2026-05-29', 'UPI', 'Delivered'),

(30, 'Ayesha Khan', 'Pune', 'Jacket', 'Clothing', 4500, 2, '2026-05-30', 'Cash', 'Shipped');



-- 1. Display all orders placed by customers from Pune
SELECT * 
FROM orders
WHERE city = 'Pune';


-- 2. Show all orders where price is greater than 5000
SELECT * 
FROM orders
WHERE price > 5000;


-- 3. Find all orders where payment mode is 'UPI'
SELECT * 
FROM orders
WHERE payment_mode = 'UPI';


-- 4. Display orders where status is 'Delivered'
SELECT * 
FROM orders
WHERE status = 'Delivered';


-- 5. Show orders where quantity is between 2 and 5
SELECT * 
FROM orders
WHERE quantity BETWEEN 2 AND 5;


-- 6. Display orders where category is 'Electronics' OR 'Clothing'
SELECT * 
FROM orders
WHERE category = 'Electronics'
OR category = 'Clothing';


-- 7. Find orders where customer name starts with 'A'
SELECT * 
FROM orders
WHERE customer_name LIKE 'A%';


-- 8. Show orders where product name contains 'Phone'
SELECT * 
FROM orders
WHERE product_name LIKE '%Phone%';


-- 9. Display all orders sorted by price in descending order
SELECT * 
FROM orders
ORDER BY price DESC;


-- 10. Show orders sorted by order_date (latest first)
SELECT * 
FROM orders
ORDER BY order_date DESC;


-- 11. Find the total revenue (price × quantity)
SELECT SUM(price * quantity) AS totalRevenue
FROM orders;


-- 12. Find the average price of products
SELECT AVG(price) AS averagePrice
FROM orders;


-- 13. Count how many orders are placed
SELECT COUNT(*) AS totalOrders
FROM orders;
