-- Create database OnlilneBookstore;
use OnlilneBookstore;

Create Table Books(
Book_ID SERIAL PRIMARY KEY ,
Title VARCHAR(100),
Author varchar(100),
Genre Varchar(5),
Published_Year INT,
Price NUMERIC (10,2),
Stock INT 
);

Alter Table OnlilneBookstore.books 
modify Genre Varchar(50);
select *from onlilnebookstore.books;

Create Table Customers(
Customer_id SERIAL PRIMARY KEY ,
Name VARCHAR(50),
Email VARCHAR(50),
Phone VARCHAR(50),
City VARCHAR (50),
Country VARCHAR(150)
);


CREATE TABLE Orders (
Order_ID serial PRIMARY KEY ,
Customer_id INT REFERENCES Customers(Customers_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_Date DATE ,
Quantity INT ,
Total_Amount NUMERIC (10,2)
);

select *from Books;
select *from customers;
select *from orders;

-- 1- RETRIEVE ALL BOOKS IN THE FICTION "Genre"
SELECT *FROM Books 
where Genre="Fiction";

SELECT Genre ,Count(*) from books 
group by genre  ;

-- 2 FIND THE BOOKS PUBLISHED AFTER THE YEAR 1950

SELECT *FROM Books
WHERE published_year>1950;

-- 3 LIST ALL THE CUSTOMER FROM CANADA 
SELECT *FROM Customers
WHERE Country="Canada";

-- 4 SHOW ORDERS PLACED IN NOVEMBER 2023
select*FROM ORDERS;

SELECT *FROM ORDERS 
WHERE ORDER_DATE BETWEEN '2023-11-01' AND '2023-11-30';

-- --5 RETRIEVE THE TOTAL STOCK OF BOOKS OF AVAILABLE 
SELECT *FROM BOOKS;

SELECT SUM(Stock) AS Total_Stock
From Books ;

-- 6 FIND THE DETAILS OF MOST EXPENSIVE BOOKS 
SELECT *FROM BOOKS 
ORDER BY PRICE  DESC LIMIT 1;

-- 7 SHOW ALL THE CUSTOMERS WHO ORDERED MORE THAN 1 QUANTITY OF BOOKS 
SELECT *FROM ORDERS;
SELECT *FROM ORDERS 
WHERE QUANTITY >1;

-- 8 RETRIEVE ALL ORDERS WHERE THE TOTAL AMOUNT EXCEEDS $20
SELECT *FROM ORDERS 
WHERE TOTAL_AMOUNT>20;

-- 9 LIST ALL GENRES AVAILABLE IN THE BOOKS TABLE 
SELECT distinct GENRE FROM BOOKS;

-- 10 FIND THE BOOK WITH LOWEST STOCK
SELECT *FROM BOOKS 
ORDER BY Stock asc Limit 1;

-- 11 CALCULATE THE TOTAL REVENUE GENERATED FROM ALL ORDERS;
SELECT *FROM ORDERS;

SELECT SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE 
FROM ORDERS;


-- ADVANCE QUESTIONS 
-- 1-RETRIEVE THE TOTAL NUMBER OF BOOKS SOLD FOR EACH GENRE \
SELECT *FROM ORDERS;
SELECT *FROM BOOKS;
SELECT *FROM CUSTOMERS;

SELECT BOOKS.GENRE,SUM(ORDERS.QUANTITY)
FROM BOOKS JOIN ORDERS 
ON BOOKS.BOOK_ID=ORDERS.BOOK_ID
GROUP BY GENRE;

-- 2-FIND THE AVERAGE PRICE OF BOOKS IN THE "FANTASY" GENRE

SELECT ROUND(AVG(PRICE),2)AS AVERAGE_PRICE 
FROM BOOKS 
WHERE GENRE="FANTASY"; 

-- 3--LIST CUSTOMERS WHO HAVE PLACED ATLEAST 2 ORDERS

SELECT CUSTOMER_ID ,COUNT(ORDER_ID) AS ORDER_COUNT 
FROM ORDERS 
GROUP BY CUSTOMER_ID 
Having Count(order_id)>=2;


-- 4 FIND THE MOST FREQUENTLY ORDERED BOOK 
SELECT O.BOOK_ID ,B.Title, COUNT(O.ORDER_ID) as ORDER_COUNT 
FROM ORDERS O 
join Books B
on O.book_id = B.book_id 
GROUP BY BOOK_ID 
ORDER BY ORDER_COUNT  Desc LIMIT 1 ;

select * from books ;

--  --5 SHOW THE TOP 3  MOST EXPENSIVE BOOKS FROM "FANTASY" GENRE 
SELECT *FROM BOOKS 
WHERE GENRE ="FANTASY"
ORDER BY PRICE DESC LIMIT 3;

-- 6 RETRIEVE THE TOTAL QUANTITY OF BOOK SOLD BY EACH AUTHOR 

SELECT *FROM ORDERS;
SELECT b.Author,sum(O.quantity) as total_quantity
from books b 
join orders o
on b.book_id =o.book_id
group by Author 
order by total_quantity DESC  ;

-- 7 LIST THE CITIES WHERE CUSTOMERS WHO SPENT OVER $30 DOLLAR ARE LOCATED

SELECT *FROM ORDERS ;
SELECT *FROM CUSTOMERS ; 

SELECT distinct(c.city) ,total_amount 
from orders o
join customers c
on o.customer_id=c.customer_id
where o.total_amount >30;


-- 8 Find the customer who spend the most on orders ;

SELECT c.Customer_id ,c.name ,sum(o.total_amount) as Total_Spent
from orders o
join Customers c 
on o.customer_id =c.customer_id
group by c.customer_id ,c.name 
ORDER BY Total_Spent Desc Limit 1;

-- 9 calculate the stock remaining after fulfilling all orders ;
SELECT * FROM BOOKS ;
SELECT *FROM ORDERS ;
SELECT *FROM CUSTOMERS ; 

SELECT b.book_id ,b.title,b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity ,
b.stock -COALESCE (SUM(O.QUANTITY),0) AS Remaining_Quantity 
from books b 
LEFT join Orders o ON B.book_id=O.book_id 
group by b.book_id order by  b.book_id;



















