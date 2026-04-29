SELECT c.name AS Category, SUM(oi.quantity * oi.unit_price) AS Total_Sales
FROM Categories c
JOIN Products p ON c.category_id = p.category_id
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY c.name;
SELECT username, email
FROM Users
WHERE user_id IN (
    SELECT user_id 
    FROM Orders 
    WHERE total_amount > 1000
);
SELECT p.name, COUNT(oi.order_id) AS Times_Ordered, SUM(oi.quantity) AS Total_Quantity_Sold
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY Total_Quantity_Sold DESC;
