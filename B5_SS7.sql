CREATE DATABASE ecommerce_multi;
USE ecommerce_multi;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name  VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0),
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id) REFERENCES customers(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO customers (name, email) VALUES
('Nguyễn Văn An', 'an@gmail.com'),
('Trần Thị Bình', 'binh@gmail.com'),
('Lê Văn Cường',  'cuong@gmail.com'),
('Phạm Thị Dung', 'dung@gmail.com'),
('Hoàng Văn Em',  'em@gmail.com'),
('Vũ Thị Hoa',    'hoa@gmail.com');


INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 1500000.00),
(1, '2025-02-10',  350000.00),
(2, '2025-01-12',  780000.00),
(2, '2025-03-01', 5200000.00),
(3, '2025-03-05',  120000.00),
(4, '2025-04-20', 9900000.00),
(4, '2025-05-02',  450000.00),
(6, '2025-05-15', 2500000.00);


SELECT
    c.id,
    c.name,
    c.email
FROM customers c
WHERE
    (
        SELECT COALESCE(SUM(o.total_amount), 0)
        FROM orders o
        WHERE o.customer_id = c.id
    )
    =
    (
        SELECT MAX(t.total_spent)
        FROM (
            SELECT
                o2.customer_id,
                SUM(o2.total_amount) AS total_spent
            FROM orders o2
            GROUP BY o2.customer_id
        ) AS t
    );
