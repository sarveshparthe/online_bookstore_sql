# Online Bookstore SQL Analysis

A SQL project that analyses the sales, inventory and customers of an online bookstore. It answers 20 business questions using three related tables.

## Dataset

| File | Rows | Columns |
|---|---|---|
| `Books.csv` | 500 | Book_ID, Title, Author, Genre, Published_Year, Price, Stock |
| `Customers.csv` | 500 | Customer_ID, Name, Email, Phone, City, Country |
| `Orders.csv` | 500 | Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount |

Orders run from December 2022 to December 2024.

## Schema

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    BOOKS ||--o{ ORDERS : "appears in"
```

`Orders.Customer_ID` links to `Customers`, and `Orders.Book_ID` links to `Books`.

## How to run

The script is written for MySQL.

1. Run the `CREATE DATABASE`, `USE` and `CREATE TABLE` statements in the `.sql` file.
2. Import the CSV files in this order: **Books, Customers, Orders** (for example, with the MySQL Workbench Table Data Import Wizard).
3. Run the queries one at a time.

## Questions answered

**Basic (11)**
- Filter books by genre and publication year
- Filter customers by country, and orders by date, quantity and amount
- List genres; find the most expensive and lowest-stock books
- Calculate total stock and total revenue

**Advanced (9)**
- Books sold by genre and by author
- Average and top prices in the Fantasy genre
- Repeat customers and the highest-spending customer
- Most frequently ordered book
- Cities of customers with orders over $30
- Stock remaining after all orders

## SQL concepts used

`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`, `LIMIT`, `SUM`, `AVG`, `COUNT`, `GROUP BY`, `HAVING`, `INNER JOIN`, `LEFT JOIN`, `COALESCE`

## Key results

| Metric | Value |
|---|---|
| Total revenue | $75,628.66 |
| Books sold | 2,697 |
| Customers who ordered | 307 |
| Repeat customers (2+ orders) | 139 |
| Top genre by units sold | Mystery (504) |
| Highest-spending customer | Kim Turner ($1,398.90) |

## Notes and limitations

- Seven books tie for most frequently ordered (4 orders each), so `LIMIT 1` shows only one of them.
- Five books tie for lowest stock (0).
- For 30 books, total quantity ordered exceeds the listed stock, so the remaining-stock query returns negative values.
- The city query checks individual orders over $30, not each customer's total spend.
