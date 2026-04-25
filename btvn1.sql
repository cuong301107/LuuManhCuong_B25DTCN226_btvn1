create database btvn25042026;
use btvn25042026;


CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') NOT NULL DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed', 'cancelled') NOT NULL DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- thêm dữ liệu 

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Hanoi', 'VIP'),
('Tran Thi B', '0902222222', 'HCM', 'VIP'),
('Le Van C', '0903333333', 'Danang', 'Normal'),
('Pham Thi D', '0904444444', 'Hue', 'Normal'),
('Hoang Van E', '0905555555', 'Hanoi', 'Normal'),
('Vu Thi F', '0906666666', 'HCM', 'Normal'),   
('Do Van G', '0907777777', 'Haiphong', 'Normal'); 
INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop A', 'Electronics', 1500, 10),
('Laptop B', 'Electronics', 1200, 5),
('Phone X', 'Electronics', 800, 0), 
('Shirt Blue', 'Fashion', 25, 50),
('Shirt Red', 'Fashion', 30, 40),
('Jeans Black', 'Fashion', 45, 20),
('Rice 5kg', 'Grocery', 10, 100),
('Milk 1L', 'Grocery', 2, 200),
('Egg Pack', 'Grocery', 3, 150),
('Bread', 'Grocery', 1, 80);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-01-10', 'completed'),
(2, '2024-01-12', 'completed'),
(3, '2024-01-15', 'cancelled'),-- 1 đơn cancelled
(4, '2024-01-18', 'completed'),
(5, '2024-01-20', 'completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1500),
(1, 4, 2, 50),
(1, 7, 1, 10),
(2, 2, 1, 1200),
(2, 5, 3, 90),
(3, 6, 1, 45),
(3, 8, 5, 10),
(4, 9, 2, 6),
(4, 10, 3, 3),
(4, 4, 1, 25),
(5, 7, 2, 20),
(5, 1, 1, 1500);

UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;
