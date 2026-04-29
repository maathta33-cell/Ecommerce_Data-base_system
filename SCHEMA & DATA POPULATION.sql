-- ======================================================
-- 1.  (Schema)
-- ======================================================

CREATE DATABASE IF NOT EXISTS OnlineStore;
USE OnlineStore;


SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Order_Items, Orders, Products, Categories, Users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150),
    price DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- ======================================================
-- 2.  (Data Population - 20 Records)
-- ======================================================


INSERT INTO Categories (name) VALUES 
('Electronics'), ('Clothing'), ('Home'), ('Sports'), ('Books'), 
('Beauty'), ('Toys'), ('Garden'), ('Automotive'), ('Grocery'), 
('Health'), ('Music'), ('Office'), ('Pets'), ('Tools'), 
('Video Games'), ('Jewelry'), ('Movies'), ('Shoes'), ('Furniture');

-- إضافة 20 مستخدم
INSERT INTO Users (username, email) VALUES 
('user1','u1@test.com'),('user2','u2@test.com'),('user3','u3@test.com'),
('user4','u4@test.com'),('user5','u5@test.com'),('user6','u6@test.com'),
('user7','u7@test.com'),('user8','u8@test.com'),('user9','u9@test.com'),
('user10','u10@test.com'),('user11','u11@test.com'),('user12','u12@test.com'),
('user13','u13@test.com'),('user14','u14@test.com'),('user15','u15@test.com'),
('user16','u16@test.com'),('user17','u17@test.com'),('user18','u18@test.com'),
('user19','u19@test.com'),('user20','u20@test.com');

-- إضافة 20 منتج (مرتبطة بالتصنيفات أعلاه)
INSERT INTO Products (name, price, category_id) VALUES 
('Phone', 500, 1), ('Laptop', 1000, 1), ('Shirt', 20, 2), ('Lamp', 30, 3), 
('Ball', 15, 4), ('Novel', 10, 5), ('Lipstick', 25, 6), ('Robot', 40, 7), 
('Pot', 12, 8), ('Oil', 50, 9), ('Milk', 3, 10), ('Vitamins', 15, 11), 
('Guitar', 200, 12), ('Pen', 2, 13), ('Cat Food', 18, 14), ('Hammer', 10, 15), 
('PS5', 500, 16), ('Ring', 150, 17), ('DVD', 5, 18), ('Boots', 80, 19);

-- إضافة 20 طلب
INSERT INTO Orders (user_id, order_date, total_amount) VALUES 
(1,'2024-01-01',500),(2,'2024-01-02',20),(3,'2024-01-03',1000),(4,'2024-01-04',30),
(5,'2024-01-05',15),(6,'2024-01-06',10),(7,'2024-01-07',25),(8,'2024-01-08',40),
(9,'2024-01-09',12),(10,'2024-01-10',50),(11,'2024-01-11',3),(12,'2024-01-12',15),
(13,'2024-01-13',200),(14,'2024-01-14',2),(15,'2024-01-15',18),(16,'2024-01-16',10),
(17,'2024-01-17',500),(18,'2024-01-18',150),(19,'2024-01-19',5),(20,'2024-01-20',80);

-- إضافة 20 تفصيل للطلبات
INSERT INTO Order_Items (order_id, product_id, quantity, unit_price) VALUES 
(1,1,1,500),(2,3,1,20),(3,2,1,1000),(4,4,1,30),(5,5,1,15),(6,6,1,10),
(7,7,1,25),(8,8,1,40),(9,9,1,12),(10,10,1,50),(11,11,1,3),(12,12,1,15),
(13,13,1,200),(14,14,1,2),(15,15,1,18),(16,16,1,10),(17,17,1,500),
(18,18,1,150),(19,19,1,5),(20,20,1,80);
