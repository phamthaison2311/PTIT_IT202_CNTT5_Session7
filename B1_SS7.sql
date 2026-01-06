CREATE database b1_ss7;
USE b1_ss7;

-- bài 1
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
('Nguyễn Văn An',   'an@gmail.com'),
('Trần Thị Bình',   'binh@gmail.com'),
('Lê Văn Cường',    'cuong@gmail.com'),
('Phạm Thị Dung',   'dung@gmail.com'),
('Hoàng Văn Em',    'em@gmail.com'),
('Vũ Thị Hoa',      'hoa@gmail.com'),
('Đặng Minh Khoa',  'khoa@gmail.com'),
('Ngô Thu Trang',   'trang@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 1500000.00),
(1, '2025-02-10',  350000.00),
(2, '2025-01-12',  780000.00),
(3, '2025-03-01', 5200000.00),
(5, '2025-03-05',  120000.00),
(6, '2025-04-20',  990000.00),
(6, '2025-05-02',  450000.00),
(7, '2025-05-15', 2500000.00);

SELECT *
FROM customers
WHERE id IN (
    SELECT DISTINCT customer_id
    FROM orders
);
