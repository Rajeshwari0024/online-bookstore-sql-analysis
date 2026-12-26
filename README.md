# Online Bookstore Sales Analysis (SQL)

## Project Overview
This project analyzes the sales data of an online bookstore using MySQL.
It answers 15 business questions about revenue, customers, genres and stock.

## Dataset
| File | Description |
|---|---|
| Books.csv | Title, author, genre, published year, price, stock |
| Customers.csv | Name, email, phone, city, country |
| Orders.csv | Customer, book, order date, quantity, total amount |

`Orders` links to `Customers` using `Customer_ID` and to `Books` using `Book_ID`.

## Skills Used
Joins, Aggregate Functions, GROUP BY, HAVING, Subquery, CASE, CTE, Window Function (RANK)

## Business Questions
1. All Fiction books, most expensive first
2. Books published after 1950
3. Orders placed in November 2023
4. Total orders, total revenue and average order value
5. Book count and average price by genre
6. Monthly revenue
7. Customer name and book title for every order
8. Quantity sold and revenue by genre
9. Top 5 customers by spending
10. Customers who placed 2 or more orders
11. Books that were never ordered
12. Books priced above the average price
13. Group books into price categories
14. Stock vs total quantity sold for each book
15. Best-selling book in each genre

## Key Insights
- Total revenue is 75,628.66 from 500 orders (average order value 151.26).
- Romance earns the highest revenue (13,086.98).
- Mystery sells the most copies (504).
- 183 books were never ordered.

## How to Run
1. Run the CREATE DATABASE and CREATE TABLE statements in `bookstore_analysis.sql`.
2. Import `Books.csv`, `Customers.csv` and `Orders.csv` in this order.
3. Run the queries one by one.
