# online-bookstore-sql-project
An Online Bookstore database project using MySQL to analyze book sales, customer behavior, revenue, and inventory through SQL queries.

# Project Overview

This project focuses on managing and analyzing an Online Bookstore database using **MySQL**.

The database contains information about books, customers, and orders. Using SQL queries, I performed data retrieval, filtering, aggregation, and analysis to gain insights into book sales, customer purchasing behavior, revenue generation, and inventory management.

Project Objectives

- Create and manage a relational database using MySQL.
- Retrieve and analyze book and customer information.
- Analyze sales performance and revenue.
- Identify customer purchasing patterns.
- Calculate book sales and remaining inventory.
- Practice basic and advanced SQL queries.

🗂️ Project Structure

```text
online-bookstore-sql-project/
│
├── datasets/
│   ├── books.csv
│   ├── customers.csv
│   └── orders.csv
│
├── online_bookstore.sql
│
└── README.md
```

🗄️ Database Structure

The project consists of three main tables:

 1. Books
- Book_ID
- Title
- Author
- Genre
- Published_Year
- Price
- Stock

2. Customers
- Customer_ID
- Name
- Email
- Phone
- City
- Country

 3. Orders
- Order_ID
- Customer_ID
- Book_ID
- Order_Date
- Quantity
- Total_Amount

 Technologies Used

- **Database:** MySQL
- **SQL Editor:** MySQL Workbench
- **Dataset Format:** CSV

 SQL Concepts Used

- Database and Table Creation
- Primary Keys and Foreign Keys
- ALTER TABLE
- SELECT and WHERE
- ORDER BY and LIMIT
- DISTINCT
- Aggregate Functions (SUM, AVG, COUNT)
- GROUP BY and HAVING
- INNER JOIN
- LEFT JOIN
- COALESCE
- Data Filtering and Aggregation

 Questions Solved

 Basic SQL Queries

1. Retrieve all books belonging to the Fiction genre.
2. Find books published after 1950.
3. List all customers from Canada.
4. Retrieve orders placed in November 2023.
5. Calculate the total stock of available books.
6. Find the most expensive book.
7. Show orders with a quantity greater than one.
8. Retrieve orders where the total amount exceeds $20.
9. List all available book genres.
10. Find the book with the lowest stock.
11. Calculate the total revenue generated from all orders.

 Advanced SQL Queries

1. Calculate the total number of books sold for each genre.
2. Find the average price of books in the Fantasy genre.
3. Identify customers who have placed at least two orders.
4. Find the most frequently ordered book.
5. Retrieve the top three most expensive books from the Fantasy genre.
6. Calculate the total quantity of books sold by each author.
7. Find cities where customers have spent over $30.
8. Identify the customer who spent the most on orders.
9. Calculate the remaining stock after fulfilling all orders.
