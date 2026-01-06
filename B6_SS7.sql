CREATE DATABASE ecommerce_having;
USE ecommerce_having;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 1500000.00),
(1, '2025-02-10',  350000.00),
(2, '2025-01-12',  780000.00),
(2, '2025-03-01', 5200000.00),
(3, '2025-03-05',  120000.00),
(4, '2025-04-20', 9900000.00),
(4, '2025-05-02',  450000.00),
(5, '2025-05-15', 2500000.00);


SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) >
(
    SELECT AVG(t.total_spent)
    FROM (
        SELECT customer_id, SUM(total_amount) AS total_spent
        FROM orders
        GROUP BY customer_id
    ) AS t
)
ORDER BY total_spent DESC;
