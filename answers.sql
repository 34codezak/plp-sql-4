-- 1. Showing the total payment amount for each payment date from payments table
SELECT payment_amount, 
	SUM(amount) AS total_amount
FROM payments
GROUP BY payment_date
ORDER BY payment_date DESC
LIMIT 5;

-- 2. Finding the average credit limit of each customer from customers table
SELECT customer_name, country AVG(credit_limit) AS average_credit_limit
FROM customers
ORDER BY customer_name, country;

-- 3. Findig the total price of products ordered from orderdetails table
SELECT product_code, quantity_ordered, SUM(quantity_ordered * price_each) AS total_price  FROM orderDetails
GROUP BY product_code, quantity_ordered
ORDER BY product_code, quantity_ordered;

-- 4. Finding the highest payment amount for each check number from payments table
SELECT check_number, MAX(amount) AS highest_payment_amount FROM payments
GROUP BY check_number
ORDER BY highest_payment_amount DESC;

