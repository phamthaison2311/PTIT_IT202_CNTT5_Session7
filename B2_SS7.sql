CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name  VARCHAR(120) NOT NULL,
    price DECIMAL(12,2) NOT NULL CHECK (price >= 0)
);

-- 4) DDL: Tạo bảng order_items
CREATE TABLE order_items (
    order_id   INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id) REFERENCES products(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO products (name, price) VALUES
('Laptop',   15000000.00),
('Mouse',      200000.00),
('Keyboard',   450000.00),
('Monitor',   3200000.00),
('Printer',   2500000.00),
('USB Cable',   50000.00),
('Webcam',     800000.00),
('Headphone', 1200000.00);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 1),  
(101, 2, 2),   
(102, 4, 1),   
(102, 3, 1),   
(103, 2, 1),  
(103, 6, 3),  
(104, 7, 1);   

SELECT *
FROM products
WHERE id IN (
    SELECT DISTINCT product_id
    FROM order_items
);
