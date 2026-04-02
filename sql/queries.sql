-- 1. Total Revenue Generated
SELECT SUM(total_amount) AS Revenue 
FROM Orders;

-- 2. Total Books Sold by Genre
SELECT b.Genre, SUM(o.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.Genre;

-- 3. Customers with Multiple Orders
SELECT o.customer_id, c.name, COUNT(o.order_id) AS Order_Count
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(o.order_id) >= 2;

-- 4. Most Frequently Ordered Book
SELECT o.book_id, b.title, COUNT(o.order_id) AS Order_Count
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY Order_Count DESC
LIMIT 1;

-- 5. Top 3 Most Expensive Fantasy Books
SELECT * 
FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;

-- 6. Total Quantity Sold by Author
SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.author;

-- 7. Cities with High Spending Customers (> $30)
SELECT DISTINCT c.city
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

-- 8. Customer with Highest Spending
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Spent DESC
LIMIT 1;

-- 9. Remaining Stock After Orders
SELECT b.book_id, b.title, b.stock,
       COALESCE(SUM(o.quantity), 0) AS Order_Quantity,
       b.stock - COALESCE(SUM(o.quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o ON b.book_id = o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;