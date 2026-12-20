USE day6_retail_sales;

-- Task 1.1: Top-5 products by revenue
SELECT
    p.product_id,
    UPPER(p.product_name) AS product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;

-- Task 1.2: Month-wise sales
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY sales_month
ORDER BY sales_month;

-- Task 1.3: Customers with more than three orders
SELECT
    c.customer_id,
    UPPER(CONCAT(c.first_name, ' ', c.last_name)) AS customer_name,
    c.city,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING COUNT(o.order_id) > 3
ORDER BY order_count DESC;

-- Task 1.4: Average basket value per city
SELECT
    c.city,
    COUNT(ot.order_id) AS total_orders,
    ROUND(AVG(ot.basket_value), 2) AS avg_basket_value
FROM customers c
JOIN (
    SELECT
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS basket_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
) ot ON c.customer_id = ot.customer_id
GROUP BY c.city
ORDER BY avg_basket_value DESC;

-- Task 1.5: Orders without payment (soft-coded with CURDATE())
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    DATE_FORMAT(o.order_date, '%d-%b-%Y') AS order_date,
    o.status,
    DATEDIFF(CURDATE(), o.order_date) AS days_since_order
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_id IS NULL
ORDER BY o.order_date;

-- Task 1.6: Customers with no orders (soft-coded with CURDATE())
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    DATE_FORMAT(c.signup_date, '%d-%b-%Y') AS signup_date,
    DATEDIFF(CURDATE(), c.signup_date) AS days_since_signup
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- Task 1.7: Product-category revenue share
WITH category_sales AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.category
)
SELECT
    category,
    ROUND(revenue, 2) AS category_revenue,
    ROUND(revenue * 100.0 / SUM(revenue) OVER (), 2) AS revenue_share_pct
FROM category_sales
ORDER BY category_revenue DESC;

-- Task 1.8: Day with the highest sales
SELECT
    o.order_date,
    DATE_FORMAT(o.order_date, '%d-%b-%Y (%W)') AS day_name,
    COUNT(DISTINCT o.order_id) AS orders_count,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC
LIMIT 1;

-- Task 3: NULL behaviour in COUNT(*), COUNT(col), SUM, AVG
SELECT
    COUNT(*) AS total_orders,
    COUNT(discount_amount) AS orders_with_discount,
    SUM(discount_amount) AS total_discount,
    ROUND(AVG(discount_amount), 2) AS avg_ignoring_nulls,
    ROUND(AVG(IFNULL(discount_amount, 0)), 2) AS avg_with_zero_for_null
FROM orders;

-- Task 4: WHERE vs HAVING
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS completed_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) >= 2
ORDER BY completed_orders DESC, c.customer_id;