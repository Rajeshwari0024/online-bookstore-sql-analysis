CREATE DATABASE bookstore;
USE bookstore;

CREATE TABLE Books (
  Book_ID INT PRIMARY KEY, Title VARCHAR(150), Author VARCHAR(100),
  Genre VARCHAR(50), Published_Year INT, Price DECIMAL(10,2), Stock INT);

CREATE TABLE Customers (
  Customer_ID INT PRIMARY KEY, Name VARCHAR(100), Email VARCHAR(100),
  Phone VARCHAR(15), City VARCHAR(100), Country VARCHAR(100));

CREATE TABLE Orders (
  Order_ID INT PRIMARY KEY, Customer_ID INT, Book_ID INT,
  Order_Date DATE, Quantity INT, Total_Amount DECIMAL(10,2),
  FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
  FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID));
  
-- 1. All Fiction books, most expensive first
SELECT * FROM books
WHERE Genre="Fiction"
ORDER BY price desc ;

-- 2. Books published after 1950
SELECT * FROM books
WHERE Published_Year >1950;

-- 3. Orders placed in November 2023
SELECT * FROM orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

-- 4. Total orders, total revenue and average order value
SELECT COUNT(*)as total_orders,
SUM(Total_Amount)as total_revenue,
ROUND(AVG(Total_Amount),2)as avg_order_value
FROM orders;

-- 5. Book count and average price by genre
SELECT Genre,COUNT(*)as book_count,
ROUND(AVG(Price),2)as avg_price
FROM books
GROUP BY Genre
order by avg_price desc;

-- 6. Monthly revenue
SELECT date_format(Order_Date,'%Y-%M')as month,
SUM(Total_Amount)as revenue
FROM orders
GROUP BY date_format(Order_Date,'%Y-%M')
ORDER BY month;

-- 7. Customer name and book title for every order
SELECT o.Order_ID, c.Name, b.Title, o.Quantity, o.Total_Amount
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
JOIN Books b ON o.Book_ID = b.Book_ID
ORDER BY o.Order_ID;

-- 8. Quantity sold and revenue by genre
SELECT b.Genre, SUM(o.Quantity) AS qty_sold, SUM(o.Total_Amount) AS revenue
FROM Orders o JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Genre ORDER BY revenue DESC;

-- 9. Top 5 customers by spending
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount) AS total_spent
FROM Customers c JOIN Orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name ORDER BY total_spent DESC LIMIT 5;

-- 10. Customers who placed 2 or more orders
SELECT c.Customer_ID,c.Name,count(o.Order_ID)as order_count
FROM customers as c
INNER JOIN orders as o
on c.Customer_ID=o.Customer_ID
GROUP BY c.Customer_ID, c.Name HAVING COUNT(o.Order_ID) >= 2
ORDER BY order_count DESC;

-- 11. Books that were never ordered (LEFT JOIN)
SELECT b.Book_ID, b.Title, b.Stock
FROM Books b LEFT JOIN Orders o ON b.Book_ID = o.Book_ID
WHERE o.Order_ID IS NULL;

-- 12. Books priced above the average price
SELECT Title, Price FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books) ORDER BY Price DESC;

-- 13. Group books into price categories
SELECT CASE WHEN Price < 15 THEN 'Budget'
            WHEN Price < 35 THEN 'Mid' ELSE 'Premium' END AS price_category,
       COUNT(*) AS books
FROM Books GROUP BY price_category;

-- 14. Each book's stock vs total sold (negative = demand exceeds stock)
-- (The data has no date for the Stock column, so this is only a comparison)
WITH sold AS (
  SELECT Book_ID, SUM(Quantity) AS qty FROM Orders GROUP BY Book_ID)
SELECT b.Book_ID, b.Title, b.Stock, COALESCE(s.qty,0) AS sold_qty,
       b.Stock - COALESCE(s.qty,0) AS stock_minus_sold
FROM Books b LEFT JOIN sold s ON b.Book_ID = s.Book_ID
ORDER BY stock_minus_sold;

-- 15. Best-selling book in each genre (including ties)
WITH book_sales AS (
  SELECT b.Genre, b.Book_ID, b.Title, SUM(o.Quantity) AS qty
  FROM Books b JOIN Orders o ON b.Book_ID = o.Book_ID
  GROUP BY b.Genre, b.Book_ID, b.Title),
ranked AS (
  SELECT *, RANK() OVER (PARTITION BY Genre ORDER BY qty DESC) AS rnk FROM book_sales)
SELECT Genre, Title, qty FROM ranked WHERE rnk = 1;
