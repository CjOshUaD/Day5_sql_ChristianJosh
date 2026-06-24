/* Scenario 1: Restocking Alert (8 points)
The warehouse manager needs to know which items are running low. Show all inventory items where
quantity_on_hand is LESS THAN or EQUAL TO the reorder_level. Sort by quantity_on_hand (lowest first).
Write your query and interpretation. */

SELECT item_id, item_name, category, quantity_on_hand
FROM inventory
WHERE quantity_on_hand <=  reorder_level
ORDER BY quantity_on_hand ASC
;

--Results: 4 rows
/* This query retrieves the ID, name, category, and available 
stock for all inventory items whose stock levels have dropped to or below their reorder point, 
listed from the highest remaining quantity to the lowest. */




/* Scenario 2: Regional Sales Analysis (8 points)
The marketing team wants to see all high-value sales (₱10,000 and above) from the NCR region. Show
the customer_name, product_name, city, and total_amount. Sort by total_amount from highest to
lowest.
Write your query and interpretation. */

SELECT customer_name, product_name, city, total_amount
FROM sales
WHERE total_amount >= 10000 AND region LIKE "%NCR%"
ORDER BY total_amount DESC
;
--Result: 8 rows
/* 
This query lists the customer name, product name, city, and sale amount 
for all sales in the NCR region that are 10,000 or more, ordered from lowest to highest amount. */




/* Scenario 3: Customer Outreach (8 points)
The customer service team wants to contact top customers in Metro Manila. From the customers table,
show all customers in NCR cities (Manila, Makati, Quezon City, Pasig) who have placed more than 5
orders. Show their name, city, total_orders, and total_spent.
Write your query and interpretation. */

SELECT first_name, last_name, city, total_orders, total_spent
FROM customers
WHERE city IN ('Manila', 'Quezon City', 'Pasig') AND total_orders >= 5
ORDER BY total_spent DESC;
--Result: 6 rows

/* This query lists all customer information—specifically highlighting their name, city, number of orders, and 
total spending—for customers living in Manila, Quezon City, or Pasig, 
sorted from the highest spender to the lowest.
 */





/* Scenario 4: Product Search (8 points)
A customer called asking about keyboard products. Search the inventory table for all items where
item_name contains the word 'Keyboard' (use LIKE). Show the item_name, warehouse,
quantity_on_hand, and unit_cost.
Write your query and interpretation. */


SELECT item_name, warehouse, quantity_on_hand, unit_cost
FROM inventory
WHERE item_name LIKE "%Keyboard%"
;
--Result: 1 row
/* This query shows the name, warehouse location, available stock, and cost for all inventory 
items that have the word "Keyboard" in their name. */





/* Scenario 5: Q2 Payment Analysis (8 points)
The finance team needs a report of all sales from Q2 2025 (April 1 to June 30) that were paid via GCash.
Show the sale_date, customer_name, product_name, total_amount, and payment_method. Sort by
sale_date.
Write your query and interpretation. */

SELECT sale_date, customer_name, product_name, total_amount, payment_method
FROM sales
WHERE sale_date BETWEEN '2025-04-01' AND '2025-06-30' AND payment_method LIKE "%GCash%"
ORDER BY sale_date DESC
;
--Result: 2 row
/* This query lists the sale date, customer name, product name, total amount, and payment method 
for all GCash transactions made between May 1, 2025, 
and June 30, 2025, sorted from the most recent date to the oldest. */


