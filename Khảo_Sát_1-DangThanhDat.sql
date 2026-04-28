DROP DATABASE IF EXISTS SalesManagement;
CREATE DATABASE SalesManagement;
USE SalesManagement;

-- Bảng sản phẩm
CREATE TABLE Products (
product_id VARCHAR(10) PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
manufacturer VARCHAR(100),
unit_price DECIMAL(12,2) NOT NULL,
stock_quantity INT DEFAULT 0
);

-- Bảng khách hàng
CREATE TABLE Customers (
customer_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(20),
address VARCHAR(255)
);

-- Bảng đơn hàng
CREATE TABLE Orders (
order_id VARCHAR(10) PRIMARY KEY,
order_date DATE,
total_amount DECIMAL(12,2),
customer_id VARCHAR(10),
FOREIGN KEY (customer_id)
REFERENCES Customers(customer_id)
);

-- Bảng chi tiết đơn hàng
CREATE TABLE Order_Detail (
order_id VARCHAR(10),
product_id VARCHAR(10),
quantity INT NOT NULL,
selling_price DECIMAL(12,2),

PRIMARY KEY(order_id,product_id),

FOREIGN KEY(order_id)
REFERENCES Orders(order_id),

FOREIGN KEY(product_id)
REFERENCES Products(product_id)
);

-- Thêm cột ghi chú
ALTER TABLE Orders
ADD note TEXT;

-- Đổi tên cột Hãng sản xuất 
ALTER TABLE Products
CHANGE manufacturer nha_san_xuat VARCHAR(100);

-- Xóa bảng Order_Detail và bảng Order
-- DROP TABLE Order_Detail;
-- DROP TABLE Orders;

-- Thêm ít nhất 5 bản ghi
-- Product
INSERT INTO Products 
VALUES
('SP001', 'iPad Pro M4', 'Apple', 29500000, 10),
('SP002', 'MacBook Air M2','Apple', 28000000, 15),
('SP003', 'Sony WH-1000XM5', 'Sony', 6500000, 40),
('SP004', 'Logitech G Pro X Superlight', 'Logitech', 12500000, 50),
('SP005', 'Asus ROG Zephyrus G14', 'Asus', 18000000, 5);

-- Customer
INSERT INTO Customers
VALUES
('KH001','Nguyen Van A','nguyenvana@gmail.com','0912635267','Hồ Chí Minh'),
('KH002','Tran Thi B','tranthib@gmail.com','0841993728','Hà Nội'),
('KH003','Le Van C','levanc@gmail.com','0919924366','Bình Dương'),
('KH004','Pham Thi D','phamthid@gmail.com','0955137745','Đồng Nai'),
('KH005','Hoang Van E','hoangvane@gmail.com', NULL,'Hải Phòng');

-- Order
INSERT INTO Orders 
VALUES
('DH001', '2026-04-12', 29500000, 'KH001', ''),
('DH002', '2026-04-15', 28000000, 'KH002', ''),
('DH003', '2026-04-18', 6500000, 'KH003', ''),
('DH004', '2026-04-20', 44000000, 'KH004', ''),
('DH005', '2026-04-25', 18000000, 'KH005', '');

-- Order Detail
INSERT INTO Order_Detail 
VALUES
('DH001', 'SP001', 1, 29500000),
('DH002', 'SP002', 2, 28000000),
('DH003','SP003', 1, 6500000),
('DH004', 'SP004', 3, 37500000),
('DH004', 'SP003', 1, 6500000),
('DH005', 'SP005', 1, 18000000);

-- Tăng giá bán 10%
SET SQL_SAFE_UPDATES = 0;
UPDATE Products
SET unit_price = unit_price * 1.10
WHERE nha_san_xuat= 'Apple';

-- Xóa khách hàng không có số điện thoại
DELETE FROM Customers
WHERE phone IS NULL
AND customer_id NOT IN
(
SELECT customer_id FROM Orders
);

SET SQL_SAFE_UPDATES = 1;

-- Tìm sản phẩm giá từ 10 đến 20 triệu
SELECT *
FROM Products
WHERE unit_price 
BETWEEN 10000000 AND 20000000;

-- Liệt kê Tên sản phẩm đã được bán trong đơn hàng có mã là 'DH001'
SELECT p.product_name
FROM Products p
JOIN Order_Detail od
ON p.product_id = od.product_id
WHERE od.order_id='DH001';

-- Thông tin khách hàng mua 'MacBook Air M2'
SELECT DISTINCT c.*
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Detail od
ON o.order_id = od.order_id
JOIN Products p
ON od.product_id = p.product_id
WHERE p.product_name='MacBook Air M2';