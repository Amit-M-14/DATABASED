CREATE DATABASE E_COM;

USE E_COM;

CREATE TABLE CUSTOMER(
C_ID INT AUTO_INCREMENT PRIMARY KEY,
NAME VARCHAR(100) NOT NULL,
EMAIL VARCHAR(100) UNIQUE,
PHONE VARCHAR(10) UNIQUE,
CITY VARCHAR(1000) NOT NULL,
CREATED_AT DATE);

CREATE TABLE CATEGORIES(
CAT_ID INT AUTO_INCREMENT PRIMARY KEY,
CAT_NAME VARCHAR (50) NOT NULL);

CREATE TABLE PRODUCT(
P_ID INT AUTO_INCREMENT PRIMARY KEY,
P_NAME VARCHAR(50) NOT NULL,
PRICE INT CHECK(PRICE>0),
CAT_ID INT NOT NULL,
STOCK INT,
SUPPLIER VARCHAR(50),
CONSTRAINT P_CATEGORY FOREIGN KEY(CAT_ID) REFERENCES CATEGORIES(CAT_ID));

CREATE TABLE ORDERS(
O_ID INT AUTO_INCREMENT PRIMARY KEY,
C_ID INT,
ORDER_DATE DATE,
STATUS VARCHAR(50),
CONSTRAINT CUSTOMER_ORDER FOREIGN KEY (C_ID) REFERENCES CUSTOMER(C_ID));

CREATE TABLE ORDER_ITEM(
ORDER_ITEM_ID INT AUTO_INCREMENT PRIMARY KEY,
O_ID INT NOT NULL,
P_ID INT NOT NULL,
QUANTITY INT,
PRICE INT,
CONSTRAINT ORDER_ITEM_ORDER FOREIGN KEY (O_ID) REFERENCES ORDERS (O_ID),
CONSTRAINT PRODUCT_ORDER FOREIGN KEY (P_ID) REFERENCES PRODUCT (P_ID));

CREATE TABLE PAYMENT(
PAY_ID INT AUTO_INCREMENT PRIMARY KEY,
O_ID INT,
PAY_METHOD VARCHAR(50),
AMOUNT INT,
PAY_DATE DATE,
STATUS VARCHAR(50));
  
INSERT INTO CUSTOMER (NAME, EMAIL, PHONE, CITY, CREATED_AT)
VALUES
('Rahul Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Hyderabad', '2025-01-10'),
('Priya Reddy', 'priya.reddy@gmail.com', '9876543211', 'Bengaluru', '2025-01-12'),
('Arjun Kumar', 'arjun.kumar@gmail.com', '9876543212', 'Chennai', '2025-01-15'),
('Sneha Patel', 'sneha.patel@gmail.com', '9876543213', 'Mumbai', '2025-01-18'),
('Vikram Singh', 'vikram.singh@gmail.com', '9876543214', 'Delhi', '2025-01-20'),
('Anjali Verma', 'anjali.verma@gmail.com', '9876543215', 'Pune', '2025-01-22'),
('Kiran Rao', 'kiran.rao@gmail.com', '9876543216', 'Hyderabad', '2025-01-25'),
('Meera Nair', 'meera.nair@gmail.com', '9876543217', 'Kochi', '2025-01-28'),
('Rohit Mehta', 'rohit.mehta@gmail.com', '9876543218', 'Ahmedabad', '2025-02-01'),
('Pooja Das', 'pooja.das@gmail.com', '9876543219', 'Kolkata', '2025-02-04'),
('Aman Gupta', 'aman.gupta@gmail.com', '9876543220', 'Jaipur', '2025-02-06'),
('Neha Joshi', 'neha.joshi@gmail.com', '9876543221', 'Lucknow', '2025-02-10'),
('Suresh Babu', 'suresh.babu@gmail.com', '9876543222', 'Vijayawada', '2025-02-12'),
('Divya Iyer', 'divya.iyer@gmail.com', '9876543223', 'Chennai', '2025-02-15'),
('Harish Yadav', 'harish.yadav@gmail.com', '9876543224', 'Hyderabad', '2025-02-18'),
('Lakshmi Devi', 'lakshmi.devi@gmail.com', '9876543225', 'Visakhapatnam', '2025-02-20'),
('Nikhil Jain', 'nikhil.jain@gmail.com', '9876543226', 'Indore', '2025-02-22'),
('Kavya Reddy', 'kavya.reddy@gmail.com', '9876543227', 'Hyderabad', '2025-02-25'),
('Manoj Kumar', 'manoj.kumar@gmail.com', '9876543228', 'Mysuru', '2025-02-27'),
('Swathi Krishna', 'swathi.krishna@gmail.com', '9876543229', 'Tirupati', '2025-03-01');

INSERT INTO CATEGORIES (CAT_NAME) VALUES
('Electronics'),
('Fashion'),
('Home & Kitchen'),
('Books'),
('Sports & Fitness');

INSERT INTO PRODUCT(P_NAME, CAT_ID, PRICE, STOCK, SUPPLIER)
VALUES
('Dell Inspiron Laptop', 1, 65000.00, 15, 'Dell India'),
('iPhone 15', 1, 79999.00, 10, 'Apple India'),
('Samsung Galaxy S24', 1, 69999.00, 12, 'Samsung India'),
('Boat Bluetooth Speaker', 1, 2499.00, 40, 'Boat'),
('Noise Smart Watch', 1, 3499.00, 35, 'Noise'),
('OnePlus Buds 3', 1, 5499.00, 30, 'OnePlus'),
('Logitech Keyboard', 1, 1499.00, 50, 'Logitech'),
('HP Wireless Mouse', 1, 899.00, 60, 'HP'),

('Puma T-Shirt', 2, 999.00, 45, 'Puma'),
('Levis Jeans', 2, 2499.00, 30, 'Levis'),
('Nike Sneakers', 2, 4999.00, 20, 'Nike'),
('Adidas Jacket', 2, 3999.00, 18, 'Adidas'),
('Skybags Backpack', 2, 1799.00, 25, 'Skybags'),
('Wildcraft Cap', 2, 699.00, 40, 'Wildcraft'),

('Prestige Mixer Grinder', 3, 3499.00, 22, 'Prestige'),
('Prestige Rice Cooker', 3, 2799.00, 20, 'Prestige'),
('Milton Water Bottle', 3, 499.00, 70, 'Milton'),
('Cello Dinner Set', 3, 1999.00, 16, 'Cello'),
('Philips Vacuum Cleaner', 3, 7999.00, 8, 'Philips'),
('Pigeon Electric Kettle', 3, 1499.00, 28, 'Pigeon'),

('Python Programming', 4, 799.00, 50, 'Pearson'),
('SQL Mastery', 4, 699.00, 40, 'McGraw Hill'),
('AI Basics', 4, 899.00, 35, 'OReilly'),
('Data Science Handbook', 4, 999.00, 25, 'Packt'),
('Machine Learning Guide', 4, 1199.00, 20, 'Springer'),

('SS Cricket Bat', 5, 2999.00, 15, 'SS'),
('Nivia Football', 5, 999.00, 30, 'Nivia'),
('Boldfit Yoga Mat', 5, 799.00, 25, 'Boldfit'),
('Kore Dumbbells 10kg', 5, 2499.00, 18, 'Kore'),
('Cockatoo Skipping Rope', 5, 399.00, 40, 'Cockatoo');

INSERT INTO ORDERS(C_ID, ORDER_DATE, STATUS)
VALUES
(1, '2025-03-01', 'Delivered'),
(2, '2025-03-02', 'Delivered'),
(3, '2025-03-03', 'Shipped'),
(4, '2025-03-04', 'Pending'),
(5, '2025-03-05', 'Cancelled'),
(6, '2025-03-06', 'Delivered'),
(7, '2025-03-07', 'Pending'),
(8, '2025-03-08', 'Shipped'),
(9, '2025-03-09', 'Delivered'),
(10, '2025-03-10', 'Cancelled'),
(11, '2025-03-11', 'Delivered'),
(12, '2025-03-12', 'Pending'),
(13, '2025-03-13', 'Delivered'),
(14, '2025-03-14', 'Shipped'),
(15, '2025-03-15', 'Delivered'),
(16, '2025-03-16', 'Pending'),
(17, '2025-03-17', 'Delivered'),
(18, '2025-03-18', 'Cancelled'),
(19, '2025-03-19', 'Shipped'),
(20, '2025-03-20', 'Delivered'),
(1, '2025-03-22', 'Pending'),
(3, '2025-03-23', 'Delivered'),
(5, '2025-03-24', 'Shipped'),
(7, '2025-03-25', 'Delivered'),
(9, '2025-03-26', 'Pending'),
(11, '2025-03-27', 'Delivered'),
(13, '2025-03-28', 'Shipped'),
(15, '2025-03-29', 'Delivered'),
(17, '2025-03-30', 'Pending'),
(19, '2025-03-31', 'Delivered'),
(2, '2025-04-01', 'Delivered'),
(4, '2025-04-02', 'Pending'),
(6, '2025-04-03', 'Shipped'),
(8, '2025-04-04', 'Delivered'),
(10, '2025-04-05', 'Cancelled'),
(12, '2025-04-06', 'Delivered'),
(14, '2025-04-07', 'Pending'),
(16, '2025-04-08', 'Delivered'),
(18, '2025-04-09', 'Shipped'),
(20, '2025-04-10', 'Delivered'),
(1, '2025-04-11', 'Delivered'),
(5, '2025-04-12', 'Pending'),
(9, '2025-04-13', 'Delivered'),
(13, '2025-04-14', 'Cancelled'),
(17, '2025-04-15', 'Shipped'),
(3, '2025-04-16', 'Delivered'),
(7, '2025-04-17', 'Pending'),
(11, '2025-04-18', 'Delivered'),
(15, '2025-04-19', 'Shipped'),
(19, '2025-04-20', 'Delivered');

SELECT * FROM PRODUCT;