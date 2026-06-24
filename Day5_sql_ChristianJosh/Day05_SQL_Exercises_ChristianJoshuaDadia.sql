-- Part A

-- 1. Show all sales from NCR where the total_amount is greater than ₱10,000.
SELECT * 
FROM sales
WHERE region = "NCR" AND total_amount > 10000;
-- Results: 8 rows


-- 2. Show all sales from Manila OR Cebu City.
SELECT *
FROM sales
WHERE city = "Manila" OR city = "Cebu City"


-- 3. Show all sales that are NOT in the Accessories category.

SELECT * 
FROM sales
WHERE category != "Accessories";
--Result: 26 rows


-- 4. Show sales from the Visayas region where the payment_method is 'Credit Card'.
SELECT *
FROM sales
WHERE region = "Visayas" AND payment_method = "Credit Card"
--Result 4 rows


-- 5. Show all sales where the category is 'Electronics' AND the quantity is greater than 1.

SELECT * 
FROM sales
WHERE category = "Electronics" AND quantity >  1;
--Result: 1 row

-- 6. Show all sales where total_amount is BETWEEN ₱2,000 AND ₱10,000.
SELECT *
FROM sales
WHERE total_amount BETWEEN 2000 AND 10000;
-- rows 23

-- 7. Show all sales from Q1 2025 (sale_date BETWEEN '2025-01-01' AND '2025-03-31').
SELECT * 
FROM sales
WHERE sale_date BETWEEN '2025-01-01' AND '2025-03-31';
--Result: rows  17


-- 8. Show all sales where the city is IN ('Makati', 'Quezon City', 'Pasig').
SELECT *
FROM sales
WHERE city IN ('Makati', 'Quezon', 'Pasig' );
---- Result: rows 12


-- 9. Show all sales where the product_name starts with 'Laptop' (use LIKE).

SELECT *
FROM sales
WHERE product_name LIKE "Laptop%"
---- Result: Rows 7


-- 10. Show all sales where the product_name contains 'USB' anywhere in the name.
SELECT *
FROM sales
WHERE product_name LIKE "%USB%"
-- Result: rows 6

-- 11. Show all sales sorted by total_amount from highest to lowest.
SELECT sale_id, customer_name, product_name, total_amount
FROM sales
ORDER BY total_amount DESC;
--Row: result 50 rows

-- 12. Show the top 5 most expensive sales (highest total_amount).
SELECT sale_id, customer_name, product_name, total_amount
FROM sales
ORDER BY total_amount DESC
LIMIT 5;
-- Result: 5 rows 


-- 13. Show all sales in the Electronics category, sorted by sale_date (oldest first).
SELECT sale_id, product_name, category, sale_date
FROM sales
WHERE category LIKE "%Electro%"
ORDER BY sale_date ASC;
--Result 16 rows


-- 14. Show the 10 most recent sales (by sale_date, newest first).
SELECT  sale_id, product_name, total_amount, sale_date
FROM sales
ORDER BY sale_date DESC
LIMIT 10
--Result: 10 rows

-- 15. Show all sales from the NCR region, sorted by category (A-Z), then by total_amount (highest first).
SELECT sale_id, product_name, region, category, total_amount
FROM sales
WHERE region = 'NCR'
ORDER BY category ASC, total_amount DESC;

