
CREATE DATABASE bai1;
USE bai1;
CREATE table customers (
    customer_id int PRIMARY key not null auto_increment,
    customer_full_name varchar(200) not null,
    customer_phone varchar(20) not null,
    customer_address varchar(100) not null,
    customer_type enum('Normal','VIP') not null
);
CREATE table products (
    product_id int PRIMARY key not null,
    product_name VARCHAR(100) not null,
    category varchar(100) not null,
    product_price decimal(10,2) check (product_price > 0),
    stock int default 0
);
create table Orders (
    order_id int primary key AUTO_INCREMENT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status enum('completed','cancelled') default 'completed',
    customer_id int not null,
    Foreign Key (customer_id) REFERENCES customers(customer_id)
);
create table orders_details (
    order_details_id int PRIMARY key AUTO_INCREMENT not null,
    quantity int not null,
    total_price DECIMAL(10,2) not null check (total_price > 0),
    order_id int not null,
    product_id int not null,
    Foreign Key (order_id) REFERENCES Orders(order_id),
    Foreign Key (product_id) REFERENCES products(product_id)
);
INSERT INTO customers (customer_full_name, customer_phone, customer_address, customer_type) VALUES
('Nguyen Van A', '0900000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '0900000002', 'Hai Phong', 'Normal'),
('Le Van C', '0900000003', 'Da Nang', 'VIP'),
('Pham Thi D', '0900000004', 'Hue', 'Normal'),
('Hoang Van E', '0900000005', 'Ha Noi', 'Normal'),
('Do Thi F', '0900000006', 'HCM', 'Normal'),
('Vu Van G', '0900000007', 'Can Tho', 'Normal');
INSERT INTO products (product_id, product_name, category, product_price, stock) VALUES
(1, 'Ao so mi', 'Thoi trang', 250000, 10),
(2, 'Quan jean', 'Thoi trang', 400000, 5),
(3, 'Ao thun', 'Thoi trang', 150000, 0),
(4, 'Laptop Dell', 'Dien tu', 15000000, 3),
(5, 'Chuot Logitech', 'Dien tu', 300000, 20),
(6, 'Ban phim co', 'Dien tu', 800000, 7),
(7, 'Sach SQL', 'Giao duc', 120000, 15),
(8, 'Sach Python', 'Giao duc', 130000, 12),
(9, 'Vo ghi', 'Giao duc', 20000, 50),
(10, 'But bi', 'Giao duc', 5000, 100);
INSERT INTO Orders (customer_id, order_status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');
INSERT INTO orders_details (quantity, total_price, order_id, product_id) VALUES
(1, 250000, 1, 1),
(2, 800000, 1, 2),
(1, 300000, 1, 5),
(1, 15000000, 2, 4),
(1, 800000, 2, 6),
(2, 240000, 3, 7),
(1, 130000, 3, 8),
(3, 60000, 4, 9),
(5, 25000, 4, 10),
(1, 250000, 5, 1),
(1, 150000, 5, 3),
(2, 300000, 5, 5);
update products
set stock = stock - 5
where product_id = 1;

