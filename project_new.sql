 DROP TABLE IF EXISTS Books;

CREATE TABLE Books(
Book_ID SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(100),
Published_Year INT,
Price NUMERIC(10, 2),
Stock INT
);

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
Customer_ID SERIAL PRIMARY KEY,
name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
Order_ID SERIAL PRIMARY KEY,
Customer_ID INT REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10, 2)
);
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--1. Retrieve all books in the fiction genre
SELECT * FROM Books
WHERE Genre='Fiction';

--2. Find books published after the year 1950
SELECT * FROM Books 
WHERE published_year>1950
ORDER BY Published_year ASC;

--3. List all customers from the canada
SELECT * FROM Customers
WHERE Country='Canada';

--4. Show orders placed in november 2023
SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30'
ORDER BY order_date ASC;

--5. Retrieve the total stock of books available
SELECT SUM(stock) AS Total_stock FROM Books;

--6. Find the details of the most expensive book
SELECT * FROM Books
ORDER BY price DESC
LIMIT 5;

--7. Show all customers who orders more than 1 quantity of a book
SELECT customer_id, quantity FROM orders
WHERE quantity>1
ORDER BY quantity ASC;

--8. Retrieve all orders where the total amount exceeds $20
SELECT * FROM orders
WHERE total_amount>20
ORDER BY total_amount ASC;

--9. List all genres available in the books table
SELECT genre FROM Books GROUP BY genre;
--OR
SELECT DISTINCT genre FROM Books;

--10. Find the book with the lowest stock
SELECT * FROM Books
ORDER BY stock ASC
LIMIT 5;

--11. Calculate the total revenue generated from all orders
SELECT SUM(total_amount) AS total_revenue FROM Orders;

--ADVANCE QUERIES

--1. Retrieve the total number of books sold for each genre
SELECT
	B.GENRE,
	SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD
FROM
	ORDERS O JOIN BOOKS B ON O.BOOK_ID = B.BOOK_ID
GROUP BY
	B.GENRE;

--2. Find the average price of books in the 'Fantasy' genre
SELECT AVG(price) AS Average_price FROM Books
WHERE genre='Fantasy';

--3. List customers who have placed at least 2 ordes
SELECT O.customer_id, C.name, COUNT(O.order_id) AS Order_Count
FROM Orders O
JOIN Customers C 
ON O.customer_id=C.customer_id
GROUP BY O.customer_id, C.name
HAVING COUNT(O.order_id)>=2
ORDER BY Order_Count DESC;

--4. Find the most frequently ordered book
SELECT O.book_id, B.title, COUNT(O.order_id) AS Order_Count
FROM Orders O
JOIN Books B
ON O.book_id=B.book_id
GROUP BY O.book_id, B.title
ORDER BY Order_Count DESC;

--5. Show the top 3 most expensive books of 'Fantasy' Genre
SELECT * FROM Books
WHERE genre='Fantasy'
ORDER BY price DESC
LIMIT 3;

--6. Retrieve the total quantity of books sold by each author
SELECT B.author, SUM(O.quantity) AS total_books_sold
FROM Books B
JOIN Orders O
ON B.book_id=O.book_id
GROUP BY B.author
ORDER BY total_books_sold DESC;

--7. List the cities where customers who spent over 30 are located
SELECT DISTINCT C.City, O.total_amount
FROM Customers C
JOIN Orders O
ON C.customer_id=O.customer_id
WHERE total_amount>30;

--8. Find the customer who spent the most on orders
SELECT C.customer_id,C.name, SUM(O.total_amount) AS total_spent
FROM Customers C
JOIN Orders O
ON C.customer_id=O.customer_id
GROUP BY C.customer_id, C.name
ORDER BY total_spent DESC
LIMIT 1;

--9. Calculate the stock remaining after fulfilling all orders
SELECT 

SELECT * FROM Orders;


