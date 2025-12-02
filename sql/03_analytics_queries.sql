
-- Total sales revenue
SELECT 
    SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;



----------------------------------
 
-- Revenue by product category

SELECT 
    p.category,
    SUM(o.quantity * p.price) AS category_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


----------------------------------

-- Customer lifetime value (CLV)

SELECT
    c.name,
    SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC;

----------------------------------

-- Daily revenue

SELECT 
    order_date,
    SUM(o.quantity * p.price) AS daily_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY order_date
ORDER BY order_date;

----------------------------------

--  Best-selling products (Top 3)

SELECT 
    p.name,
    SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC
LIMIT 3;

----------------------------------

-- Window Function: Running revenue

SELECT
    order_date,
    SUM(o.quantity * p.price) AS daily_rev,
    SUM(SUM(o.quantity * p.price)) OVER (ORDER BY order_date) AS running_total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY order_date
ORDER BY order_date;



