SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM customers;
SELECT first_name, last_name, email, country
FROM customers
WHERE country = 'India';
SELECT product_name, price, stock
FROM products
ORDER BY price DESC;
SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM products p
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name;
SELECT 
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.total_amount,
    o.status
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;
SELECT 
    c.customer_id, 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_id,
    o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id; 
SELECT 
    o.order_id, 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.total_amount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING total_spent > (
    SELECT AVG(total_amount) FROM orders
);
CREATE OR REPLACE VIEW avg_revenue_per_user AS
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount), 2) AS total_spent,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;
SELECT * FROM avg_revenue_per_user;
CREATE INDEX idx_customer_country ON customers(country);
CREATE INDEX idx_order_date ON orders(order_date);
CREATE INDEX idx_reviews_product ON reviews(product_id);
CREATE INDEX idx_payment_status ON payments(payment_status);
CREATE INDEX idx_shipments_courier ON shipments(courier);
EXPLAIN SELECT * FROM orders WHERE order_date BETWEEN '2025-10-01' AND '2025-10-31';
EXPLAIN SELECT * FROM reviews WHERE product_id = 1;
EXPLAIN SELECT * FROM payments WHERE payment_status = 'Completed';
