-- Which city purchases the most?
SELECT
    c.city,
    SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Which category has the highest avg order value?
SELECT
    p.category,
    AVG(o.quantity * p.price) AS avg_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY avg_order_value DESC;

-- Repeat customer analysis (customers with >1 orders)
SELECT
    c.name,
    COUNT(*) AS orders_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.name
HAVING COUNT(*) > 1;
