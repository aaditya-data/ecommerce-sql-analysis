USE ecommerce;

# TOTAL REVENUE ?
 
SELECT SUM(amount) AS total_revenue
FROM payments; 

# REVENUE BY PRODUCTS ?

SELECT p.product_name, SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
INNER JOIN products p 
ON oi.product_id = p.product_id
INNER JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY revenue DESC;

# TOP CUSTOMERS BY SPEND ?

SELECT c.name, SUM(p.amount) AS total_spend
FROM customers c
INNER JOIN orders o 
ON c.customer_id = o.customer_id
INNER JOIN payments p 
ON p.order_id = o.order_id
GROUP BY c.name
ORDER BY total_spend DESC;

# BEST SELLING PRODUCTS ?

SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

# CANCELLED ORDERS COUNT ?

SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';