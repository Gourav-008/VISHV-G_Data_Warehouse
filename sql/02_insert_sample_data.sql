
-- Insert Customer Data
INSERT INTO dim_customer
(customer_name, city, state)
VALUES
('Rahul Sharma', 'Bhopal', 'Madhya Pradesh'),
('Amit Verma', 'Indore', 'Madhya Pradesh'),
('Priya Singh', 'Bangalore', 'Karnataka'),
('Neha Patel', 'Mumbai', 'Maharashtra'),
('Rohit Gupta', 'Delhi', 'Delhi');

-- Insert Product Data
INSERT INTO dim_product
(product_name, category, price)
VALUES
('Laptop', 'Electronics', 55000),
('Smartphone', 'Electronics', 25000),
('Headphones', 'Accessories', 2000),
('Keyboard', 'Accessories', 1500),
('Monitor', 'Electronics', 12000);

-- Insert Date Data
INSERT INTO dim_date
(date_id, full_date, month, quarter, year)
VALUES
(20260101, '2026-01-01', 'January', 'Q1', 2026),
(20260102, '2026-01-02', 'January', 'Q1', 2026),
(20260103, '2026-01-03', 'January', 'Q1', 2026),
(20260104, '2026-01-04', 'January', 'Q1', 2026),
(20260105, '2026-01-05', 'January', 'Q1', 2026);

-- Insert Sales Data
INSERT INTO fact_sales
(customer_id, product_id, date_id, quantity, total_amount)
VALUES
(1, 1, 20260101, 2, 110000),
(2, 2, 20260102, 1, 25000),
(3, 3, 20260103, 3, 6000),
(4, 4, 20260104, 2, 3000),
(5, 5, 20260105, 1, 12000),
(1, 2, 20260103, 2, 50000),
(3, 1, 20260105, 1, 55000);
