Use bookstore;
-- Tier 1 — Querying a Single Table

-- Q1. List every book's title and price, with the most expensive first
SELECT B.title, B.price
FROM books B
ORDER by B.price DESC;

-- Q2. Show the titles and publication years of all books published after the year 2000.
SELECT B.title, B.publication_year
FROM books B
WHERE B.publication_Year > 2000;

-- Q3. List the full details of all customers from the USA.
SELECT *
FROM customers C
WHERE C.country = "USA";

-- Q4. The marketing team wants to know which countries we have customers in. List each
-- country only once.
SELECT DISTINCT C.country
FROM customers C;

-- Q5. Show the 5 cheapest books (title and price).
SELECT B.title, B.price
FROM books B
Order by B.price
LIMIT 5;

-- Q6. Find every book whose title contains the word "Foundation".
SELECT *
FROM books B
WHERE B.title LIKE "%FOUNDATION%";

-- Q7. List all books that are out of stock (stock quantity of 0).
SELECT *
FROM books B
WHERE B.stock_quantity = 0;


