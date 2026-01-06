CREATE DATABASE ecommerce_avg;
USE ecommerce_avg;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 1500000.00),
(2, '2025-01-06',  320000.00),
(3, '2025-01-07',  780000.00),
(1, '2025-01-08', 6200000.00),
(4, '2025-01-09', 2400000.00),
(5, '2025-01-10',  450000.00),
(2, '2025-01-11', 5100000.00);


SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);


