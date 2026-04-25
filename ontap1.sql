CREATE DATABASE  Business_Analyst;
USE  Business_Analyst;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 3) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10, 3) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (full_name, phone, address, customer_type)
VALUES
	('Nguyen Van A', '090000001', 'Ha Noi', 'Normal'),
	('Dansuraito Ahiru', '0844302612', 'HCM', 'Normal'),
	('Phoạm Voăn Thái', '09036633663', 'Da Nang', 'Normal'),
	('Trưn Cong Suy', '0976366634', 'Hue', 'Normal'),
	('Diêm Thống Nhất', '0911111115', 'Can Tho', 'Normal'),
	('Dick Grayson', '0966666676', 'Gotham', 'VIP'),
	('Quyền Chí Long', '0928373737', 'Seoul', 'VIP');
    
INSERT INTO products (product_name, category, price, stock) 
VALUES
	('Laptop Dell', 'Điện tử', 25000.000, 10),
	('iPhone 17', 'Điện tử', 34000.000, 5),
	('Headphone Sony', 'Điện tử', 20000.000, 0),
	('T-Shirt', 'Quần áo', 200.000, 50),
	('Jeans', 'Quần áo', 400.000, 30),
	('Jacket', 'Quần áo', 600.0000, 20),
	('Nồi cơm điện', 'Đồ gia dụng', 80.000, 15),
	('Blender', 'Đồ gia dụng', 50.000, 25),
	('Lò vi sóng', 'Đồ gia dụng', 1000.000, 10),
	('PS5', 'Điện tử', 300000.000, 40);
    
INSERT INTO orders (customer_id, order_date, status) 
VALUES
	(1, '2025-01-01', 'completed'),
	(2, '2025-01-02', 'cancelled'),
	(3, '2025-01-03', 'cancelled'),
	(4, '2025-01-04', 'completed'),
	(7, '2025-01-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price)
VALUES
	(1, 1, 1, 25000.000), 
	(1, 3, 2, 40000.000),
	(1, 4, 2, 400.000),
	(2, 2, 1, 34000.000),
	(2, 5, 2, 800.000), 
	(3, 6, 1, 600.000), 
	(3, 7, 1, 80.000),
	(4, 8, 2, 100.000),
	(4, 9, 1, 1000.000),
	(4, 10, 1, 300000.000),
	(5, 1, 1, 25000.000),
	(5, 2, 1, 34000.000);
    
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;

UPDATE products
SET stock = stock-5
WHERE product_id = 1;