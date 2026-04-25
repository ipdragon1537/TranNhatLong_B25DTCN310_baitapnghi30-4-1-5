CREATE DATABASE bai3;
USE bai3;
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
('Nguyễn Văn A', '0900000001', 'Hà Nội', 'VIP'),
('Trần Thị B', '0900000002', 'Hải Phòng', 'Normal'),
('Nguyễn Văn C', '0900000003', 'Đà Nẵng', 'VIP'),
('Phạm Thị D', '0900000004', 'Huế', 'Normal'),
('Hoàng Văn E', '0900000005', 'Hà Nội', 'Normal'),
('Đỗ Thị F', '0900000006', 'HCM', 'Normal'),
('Vũ Văn G', '0900000007', 'Cần Thơ', 'Normal');
INSERT INTO products (product_id, product_name, category, product_price, stock) VALUES
(1, 'Coca Cola', 'Nước giải khát', 10000, 20),
(2, 'Pepsi', 'Nước giải khát', 12000, 15),
(3, 'Trà xanh', 'Nước giải khát', 8000, 10),
(4, 'Nước cam', 'Nước giải khát', 30000, 0),
(5, 'Bia', 'Nước giải khát', 50000, 25),
(6, 'Áo sơ mi', 'Thời trang', 250000, 10),
(7, 'Quần jean', 'Thời trang', 400000, 5),
(8, 'Laptop Dell', 'Điện tử', 15000000, 3),
(9, 'Chuột Logitech', 'Điện tử', 300000, 20),
(10, 'Bàn phím cơ', 'Điện tử', 800000, 7);
INSERT INTO Orders (customer_id, order_status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');
insert into orders_details (quantity, total_price, order_id, product_id) values
(1, 10000, 1, 1),     
(2, 24000, 1, 2),   
(1, 50000, 1, 5),  
(1, 30000, 2, 4),    
(1, 250000, 2, 6),    
(2, 800000, 3, 7),     
(1, 15000000, 3, 8),  
(3, 900000, 4, 9),    
(5, 4000000, 4, 10),   
(1, 10000, 5, 1),  
(1, 8000, 5, 3),     
(2, 100000, 5, 5);

select sum(od.total_price) as total_revenue
from Orders o
join orders_details od on o.order_id = od.order_id
where o.order_status = 'completed'; 

select category as 'Tên danh mục',count(product_id) as 'Số lượng sản phẩm',avg(product_price) as 'Giá trung bình'
from products
group by category;

select c.customer_full_name,sum(od.total_price) as 'Tổng tiền'
from customers c
join orders o on c.customer_id = o.customer_id
join orders_details od on o.order_id = od.order_id
where o.order_status = 'completed'
group by c.customer_id, c.customer_full_name
having sum(od.total_price) > 500000;

select product_id, product_name, category, product_price, stock
from products
where product_price > (
    select avg(product_price)
    from products
);