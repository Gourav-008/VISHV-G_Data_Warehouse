
-- 1. Complete Sales Details
SELECT
    f.sales_id,
    c.customer_name,
    p.product_name,
    d.full_date,
    f.quantity,
    f.total_amount
FROM fact_sales f
JOIN dim_customer c ON f.customer_id = c.customer_id
JOIN dim_product p ON f.product_id = p.product_id
JOIN dim_date d ON f.date_id = d.date_id;


-- 2. Total Sales Summary
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value
FROM fact_sales;


-- 3. Product-wise Revenue
SELECT
    p.product_name,
    SUM(f.total_amount) AS total_revenue
FROM fact_sales f
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;


-- 4. Customer-wise Sales
SELECT
    c.customer_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales f
JOIN dim_customer c ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC;


-- 5. Monthly Sales
SELECT
    d.month,
    d.year,
    SUM(f.total_amount) AS monthly_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.month, d.year;
