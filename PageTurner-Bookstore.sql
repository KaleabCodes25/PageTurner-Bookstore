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

-- Tier 2 — Summarizing Data
-- Q8. How many books does the store carry in total?
SELECT COUNT(*)
FROM books ;

-- Q9. What is the average price of a book? (Round it to 2 decimal places.)
SELECT ROUND(AVG(B.price), 2) AS Average
FROM books B;

-- Q10. What are the highest and lowest book prices in the store?
SELECT MAX(B.price),MIN(B.price)
FROM books B;

-- Q11. How many books belong to each genre? Show the genre_id and the count. (Stretch
-- the moment you're comfortable: show the genre name instead of its id — that needs a
-- join, which is Tier 3.)
SELECT G.name , COUNT(G.name) AS BookCount
FROM books B
INNER JOIN genres G ON B.genre_id = G.genre_id
GROUP by G.name;

-- Q12. What is the total stock quantity held in each genre?
SELECT G.name ,SUM(B.stock_quantity) AS TotalStock
FROM books B
INNER JOIN genres G on B.genre_id = G.genre_id
GROUP by G.name;

-- Q13. List only the genres that contain more than 3 books.
SELECT G.name, COUNT(G.name) AS Count
From books B
INNER JOIN genres G ON B.genre_id = G.genre_id
GROUP by G.name 
HAVING Count > 3;

-- Q14. For each order status (Completed, Shipped, etc.), count how many orders have it.
SELECT O.status, COUNT(O.status) AS StatusCount
FROM orders O
GROUP by O.status;

-- Tier 3 — Combining Tables with JOINs
-- Q15. List each book title alongside its author's full name (first and last name).
SELECT B.title, CONCAT(A.first_name ,' ', A.last_name) AS `Full name`
FROM books B
INNER JOIN authors A ON B.author_id = A.author_id;

-- Q16. List each book title alongside its genre name
SELECT B.title, G.name
FROM books B
INNER JOIN genres G ON B.genre_id = G.genre_id;

-- Q17. Show every order's order id, order date, and the customer's full name.
SELECT O.order_id, O.order_date, CONCAT(C.first_name ,' ', C.last_name) AS `Full name`
FROM orders O
INNER JOIN customers C ON O.customer_id = C.customer_id;

-- Q18. Show each order item's book title, quantity, and unit price.
SELECT B.title, OD.quantity, OD.unit_price
FROM order_items OD
INNER JOIN books B ON OD.book_id = B.book_id;

-- Q19. List every author and how many books they have written. Authors with no books should
-- still appear, showing a count of 0.
SELECT CONCAT(A.first_name ,' ', A.last_name) AS FullName, COUNT(B.title) AS BookCount
FROM authors A
LEFT JOIN books B ON A.author_id = B.author_id
GROUP by FullName;

-- Q20. List every customer's full name and how many orders they have placed. Customers who
-- have never ordered should still appear, showing 0.
SELECT CONCAT(C.first_name ,' ', C.last_name) AS FullName , COUNT(O.order_id) AS OrderCount
FROM customers C
LEFT JOIN orders O ON C.customer_id = O.customer_id
GROUP by FullName;

-- Q21. For each book that has at least one review, show its title and its average rating
-- (rounded to 1 decimal place).
SELECT B.title, ROUND(AVG(R.rating),1) AS Average
FROM reviews R
INNER JOIN books B ON R.book_id = B.book_id
GROUP by B.title;

-- Tier 4 — Subqueries & Nested Questions
-- Q22. Find all books priced above the average book prices
SELECT B.title, B.price
FROM books B
WHERE B.price < (
		SELECT AVG(price)
        FROM books);
        
-- Q23. Find all books that have never been ordered (they appear in books but never in
-- order_items).
SELECT B.book_id, B.title, OD.order_item_id 
FROM books B
LEFT JOIN order_items OD ON B.book_id = OD.book_id
WHERE B.book_id
 NOT IN (SELECT book_id
		FROM order_items);
        
-- Q24. Find all customers who have never placed an order.
SELECT CONCAT(C.first_name ,' ', C.last_name) AS FullName 
FROM customers C
LEFT JOIN orders O ON C.customer_id = O.customer_id
WHERE O.customer_id is NULL;

-- Q25. Which book has the most total reviews? Show the title and the number of reviews.
SELECT B.title, COUNT(R.review_id) AS ReviewCount
FROM books B
INNER JOIN reviews R ON B.book_id = R.book_id
GROUP by B.book_id,B.title
ORDER by ReviewCount DESC
LIMIT 1;

-- Tier 5 — Stretch Challenges
-- 26. Which single book has sold the most total copies (sum of quantities across all orders)?
-- Show the title and the total copies sold.
SELECT B.title, SUM(OI.quantity) AS TotalSold
FROM books B
INNER JOIN order_items OI ON B.book_id = OI.book_id
GROUP by B.title
ORDER by TotalSold DESC
LIMIT 1;

-- Q27. Show the total revenue (quantity * unit_price) generated by each genre,
-- highest first.
SELECT G.name,SUM(OI.quantity * OI.unit_price) As TotalRevenue
FROM order_items OI
INNER JOIN books B ON OI.book_id = B.book_id
INNER JOIN genres G ON B.genre_id = G.genre_id
GROUP by G.name
ORDER by TotalRevenue DESC;

-- Q28. Show each customer's full name and the total amount they have spent, highest
-- spender first. (Customers who never ordered can be left out or shown as 0 — your
-- choice; note which you did.)
SELECT CONCAT(C.first_name,' ', C.last_name) AS FullName, SUM(OI.quantity * OI.unit_price) AS TotalSpend
FROM customers C
LEFT JOIN Orders O ON C.customer_id = O.customer_id
LEFT JOIN order_items OI ON O.order_id = OI.order_id
GROUP by FullName
ORDER by TotalSpend DESC;
-- Left as null;

-- Q29. Which author has the highest average review rating across all of their books?
SELECT CONCAT(A.first_name,' ',A.last_name) AS AuthorName
FROM authors A 
INNER JOIN books B ON A.author_id = B.author_id
INNER JOIN reviews R ON B.book_id = R.book_id
GROUP by AuthorName
ORDER by AVG(R.rating) DESC
LIMIT 1;

-- Q30. (Hard) For each genre, find the most expensive book in that genre — show the genre
-- name, the book title, and its price.
SELECT G.name , B.title, B.price
FROM genres G
INNER JOIN books B ON G.genre_id = B.genre_id
WHERE B.price = (SELECT MAX(price)
					 FROM books B2
                     WHERE G.genre_id = B2.genre_id)
ORDER by B.price DESC;                     
        









      





