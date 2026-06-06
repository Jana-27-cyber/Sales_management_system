
-- BASIC QUERIES 


-- 1. Retrieve all records from customer_sales
SELECT * FROM customer_sales;

-- 2. Retrieve all records from branches
SELECT * FROM branches;

-- 3. Retrieve all records from payment_splits
SELECT * FROM payment_splits;

-- 4. Display all sales with status = 'Open'
SELECT *
FROM customer_sales
WHERE status = 'Open';


-- AGGREGATION QUERIES 


-- 5. Total gross sales across all branches
SELECT SUM(gross_sales) AS total_gross_sales
FROM customer_sales;

-- 6. Total received amount across all sales
SELECT SUM(received_amount) AS total_received_amount
FROM customer_sales;

-- 7. Total pending amount across all sales
SELECT SUM(pending_amount) AS total_pending_amount
FROM customer_sales;

-- 8. Average gross sales amount
SELECT AVG(gross_sales) AS average_gross_sales
FROM customer_sales;


-- JOIN BASED QUERIES 


-- 9. Sales details with branch name
SELECT
cs.sale_id,
cs.name,
cs.product_name,
cs.gross_sales,
b.branch_name
FROM customer_sales cs
JOIN branches b
ON cs.branch_id = b.branch_id;

-- 10. Sales details with total payment received
SELECT
cs.sale_id,
cs.name,
cs.gross_sales,
SUM(ps.amount_paid) AS total_payment_received
FROM customer_sales cs
JOIN payment_splits ps
ON cs.sale_id = ps.sale_id
GROUP BY
cs.sale_id,
cs.name,
cs.gross_sales;

-- 11. Branch-wise total gross sales
SELECT
b.branch_name,
SUM(cs.gross_sales) AS total_sales
FROM customer_sales cs
JOIN branches b
ON cs.branch_id = b.branch_id
GROUP BY b.branch_name;

-- 12. Sales along with payment method used
SELECT
cs.sale_id,
cs.name,
cs.product_name,
ps.payment_method
FROM customer_sales cs
JOIN payment_splits ps
ON cs.sale_id = ps.sale_id;




-- 13. Sales where pending amount > 5000
SELECT *
FROM customer_sales
WHERE pending_amount > 5000;

-- 14. Top 3 highest gross sales
SELECT *
FROM customer_sales
ORDER BY gross_sales DESC
LIMIT 3;

-- 15. Payment method-wise total collection
SELECT
payment_method,
SUM(amount_paid) AS total_collection
FROM payment_splits
GROUP BY payment_method;
