SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;

-- 1) Retrieve the total number of books sold for each genre
SELECT  b.Genre, SUM(o.Quantity ) As Total_books_sold
FROM orders o
JOIN books b ON o.Book_ID = b.Book_ID 
GROUP BY b.Genre ;

-- 2) Find the average price of books in the "Fantasy " genre
SELECT Genre, AVG(Price) AS Avg_price
FROM books
WHERE Genre = 'Fantasy'
GROUP BY Genre;

-- 3) List customers who have placed atlest 2 orders
SELECT c.Name, COUNT(o.Order_ID) AS order_count
FROM orders o 
JOIN customers c ON c.Customer_ID = o.Customer_ID 
GROUP BY c.Name 
HAVING COUNT(Order_ID) >= 2;

-- 4) Find the most frequently ordered book
SELECT b.Title, o.Book_ID, COUNT(o.Order_ID) AS Order_count
FROM orders o
JOIN books b ON o.Book_ID = b.Book_ID
GROUP BY Book_ID 
ORDER BY Order_count DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of 'fantasy Gnere'
SELECT Genre, Price
FROM books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6)Retrieve the total quantity of books sold by each author 
SELECT SUM(o.Quantity), (b.Author)
FROM orders o
JOIN books b ON b.BooK_ID = o.Book_ID
GROUP BY b.Author;

-- 7)List the cities where customers who spent over $300 are located
SELECT DISTINCT c.City, o.Total_Amount 
FROM orders o
JOIN customers c ON c.Customer_ID = o.Customer_ID
WHERE o.Total_Amount > 300;

-- 8) Find the customer who spent the most on orders
SELECT c.Name , c.Customer_ID, SUM(o.Total_Amount) AS total_spent
FROM orders o 
JOIN customers c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID , c.Name
ORDER BY total_spent DESC;

-- 9) Calculate the stock remaining after fulfulling all orders
 SELECT b.Book_ID, b.Title, b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_quantity,
        b.Stock - COALESCE(SUM(o.Quantity),0) AS Remaining_Quantity
 FROM books b
 JOIN orders o ON b.Book_ID = o.Book_ID
 GROUP BY b.Book_ID;

-- 10) Find the top 2 best- selling books in each genre based on total quantity sold.
 WITH top_selling AS (
      SELECT b.Genre, 
             b.Title,
             b.Book_ID,
             b.Price, 
             SUM(o.Quantity) AS total_quantity,
             DENSE_RANK() OVER (
                 PARTITION BY b.Genre
                 ORDER BY SUM(o.Quantity) DESC ) AS rnk
     FROM orders o
	 JOIN books b ON b.Book_ID = o.Book_ID 
     GROUP BY b.Genre, b.Book_ID, b.Title
 )
 SELECT Genre,
        Price,
        Title,
        Book_ID,
        total_quantity
FROM top_selling
WHERE rnk <= 2;

--  11) Show each book title , genre and price along with average price of its genre, 
--  and list only the book priced above their genres average
WITH each_book AS (
     SELECT Title,
            Genre,
            Price,
			AVG(Price) OVER (PARTITION BY Genre ) AS avg_price
	 FROM books
)
SELECT Title,
       Genre,
       Price,
       avg_price
FROM each_book
WHERE price > avg_price;

-- 12) Find the customers whose total spending is higher than the average total spending of all customers
WITH total_spending AS (
	  SELECT c.Name,
			 c.Customer_ID,
             SUM(o.Total_Amount) AS total_spent
	  FROM orders o 
      JOIN customers c ON c.Customer_ID = o.Customer_ID 
      GROUP BY c.Name, c.Customer_ID
)
SELECT Customer_ID,
       Name,
       total_spent
FROM total_spending
WHERE total_spent > (SELECT AVG(total_spent) 
FROM total_spending)
ORDER BY total_spent DESC;

-- 13) Find the genres whose total quantity sold is above the average quantity sold per genre
WITH quantity_sales AS(
     SELECT b.Genre,
           SUM(o.Quantity) AS total_quantity
	 FROM orders o 
     JOIN books b ON b.Book_ID = o.Book_ID
     GROUP BY b.Genre
)
SELECT Genre,
       total_quantity
FROM quantity_sales
WHERE total_quantity > (SELECT AVG(total_quantity) FROM quantity_sales)
ORDER BY total_quantity DESC;






















