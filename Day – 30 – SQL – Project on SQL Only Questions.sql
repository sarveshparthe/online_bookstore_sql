-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the database
use OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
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


-- Import Data into Books Table 


-- Import Data into Customers Table


-- Import Data into Orders Table



-- 1) Retrieve all books in the "Fiction" genre:

select* from
books where Genre='Fiction';

-- 2) Find books published after the year 1950:
select* from
books where Published_year>1950;

-- 3) List all customers from the Canada:
select * from customers where Country='Canada';
-- 4) Show orders placed in November 2023:
select * from orders
where Order_Date>= '2023-11-01' AND Order_Date<='2023-11-30';

-- 5) Retrieve the total stock of books available:
select sum(Stock) as Book_available from Books;

-- 6) Find the details of the most expensive book:
select * from Books order by Price desc limit 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
select * from orders where quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders where Total_Amount>20;

-- 9) List all genres available in the Books table:
select distinct(genre) from Books;

-- 10) Find the book with the lowest stock:
select * from Books order by Stock asc Limit 1;

-- 11) Calculate the total revenue generated from all orders:
select sum(Total_Amount) as Total_revenue from orders;
-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
select B.Genre, Sum(O.quantity) from books B inner join orders O on B.Book_ID = O.Book_ID group by B.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:
select avg(price) as Fantasy_avg_price from books where genre= 'Fantasy';


-- 3) List customers who have placed at least 2 orders:
select c.Name, count(o.Order_ID) from Customers c 
join orders o on c.Customer_ID= o.Customer_ID 
group by c.Name having count(o.Order_ID)>1 ;

-- 4) Find the most frequently ordered book:
select o.Book_ID,b.Title, count(o.Order_ID) as Order_count from orders o
join books b on o.Book_ID=b.Book_ID 
Group by o.Book_ID, b.Title
Order by Order_count desc Limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from
books where Genre='Fantasy' Order By Price desc limit 3;


-- 6) Retrieve the total quantity of books sold by each author:
select b.author, sum(o.Quantity) as Quantity_sold from Books b
join orders o on b.Book_ID=o.Book_ID
group by b.author;

-- 7) List the cities where customers who spent over $30 are located:
select c.City, o.Total_Amount as Amount from customers c
join orders o on c.Customer_ID=o.Customer_ID where o.Total_Amount>30;

-- 8) Find the customer who spent the most on orders:
select o.customer_ID,c.Name, sum(o.Total_Amount) as Amount_spent from orders o 
join customers c on o.Customer_ID=c.Customer_ID group by o.Customer_ID order by Amount_spent DESC Limit 1; 

-- 9) Calculate the stock remaining after fulfilling all orders:
select b.book_id,b.Title,b.stock, coalesce(sum(Quantity),0) as Total_quantity,
b.stock- coalesce(sum(Quantity),0) AS Remaining_quantity
From books b
Left join orders o on b.Book_ID=o.Book_ID group by b.Book_ID
order by Book_ID;





