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

SELECT * FROM CUSTOMER;

INSERT INTO CATEGORIES (CAT_NAME) VALUES
('Electronics'),
('Fashion'),
('Home & Kitchen'),
('Books'),
('Sports & Fitness');

SELECT * FROM CATEGORIES;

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

SELECT * FROM PRODUCT;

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

SELECT * FROM ORDERS;

INSERT INTO ORDER_ITEM(O_ID, P_ID, QUANTITY, PRICE) VALUES
(1,1,1,65000),(1,8,1,899),
(2,2,1,79999),(2,7,1,1499),
(3,3,1,69999),(3,4,2,2499),
(4,9,2,999),(4,10,1,2499),
(5,11,1,4999),(5,13,1,1799),
(6,15,1,3499),(6,17,2,499),
(7,19,1,7999),(7,20,1,1499),
(8,21,2,799),(8,22,1,699),
(9,23,1,899),(9,24,1,999),
(10,25,1,1199),(10,26,1,2999),
(11,27,2,999),(11,28,1,799),
(12,29,1,2499),(12,30,2,399),
(13,5,1,3499),(13,6,1,5499),
(14,12,1,3999),(14,14,2,699),
(15,16,1,2799),(15,18,1,1999),
(16,3,1,69999),(16,11,1,4999),
(17,2,1,79999),(17,21,1,799),
(18,7,2,1499),(18,15,1,3499),
(19,24,2,999),(19,30,1,399),
(20,1,1,65000),(20,27,1,999),

(21,9,1,999),(21,18,1,1999),
(22,4,2,2499),(22,22,1,699),
(23,6,1,5499),(23,29,1,2499),
(24,20,2,1499),(24,13,1,1799),
(25,2,1,79999),(25,5,1,3499),
(26,26,1,2999),(26,28,2,799),
(27,10,1,2499),(27,15,1,3499),
(28,1,1,65000),(28,23,2,899),
(29,19,1,7999),(29,24,1,999),
(30,3,1,69999),(30,21,1,799),

(31,7,1,1499),(31,17,3,499),
(32,11,2,4999),(32,12,1,3999),
(33,5,1,3499),(33,18,1,1999),
(34,25,2,1199),(34,27,1,999),
(35,30,3,399),(35,14,2,699),
(36,16,1,2799),(36,6,1,5499),
(37,2,1,79999),(37,29,1,2499),
(38,20,1,1499),(38,22,2,699),
(39,8,2,899),(39,9,1,999),
(40,1,1,65000),(40,24,1,999),

(41,4,1,2499),(41,26,1,2999),
(42,13,2,1799),(42,21,1,799),
(43,3,1,69999),(43,15,1,3499),
(44,5,2,3499),(44,30,1,399),
(45,19,1,7999),(45,23,1,899),
(46,2,1,79999),(46,18,2,1999),
(47,11,1,4999),(47,17,1,499),
(48,6,1,5499),(48,28,2,799),
(49,1,1,65000),(49,25,1,1199),
(50,7,2,1499),(50,29,1,2499);

SELECT * FROM ORDER_ITEM;

INSERT INTO PAYMENT(O_ID, PAY_METHOD, AMOUNT, PAY_DATE, STATUS) VALUES
(1,'UPI',65899.00,'2025-03-01','Success'),
(2,'Credit Card',81498.00,'2025-03-02','Success'),
(3,'Debit Card',74997.00,'2025-03-03','Success'),
(4,'Cash on Delivery',4497.00,'2025-03-04','Pending'),
(5,'UPI',6798.00,'2025-03-05','Failed'),
(6,'Net Banking',4497.00,'2025-03-06','Success'),
(7,'Credit Card',9498.00,'2025-03-07','Pending'),
(8,'UPI',2297.00,'2025-03-08','Success'),
(9,'Debit Card',1898.00,'2025-03-09','Success'),
(10,'Cash on Delivery',4198.00,'2025-03-10','Failed'),
(11,'UPI',2797.00,'2025-03-11','Success'),
(12,'Credit Card',3297.00,'2025-03-12','Pending'),
(13,'Net Banking',8998.00,'2025-03-13','Success'),
(14,'Debit Card',5397.00,'2025-03-14','Success'),
(15,'UPI',4798.00,'2025-03-15','Success'),
(16,'Credit Card',74998.00,'2025-03-16','Pending'),
(17,'UPI',80798.00,'2025-03-17','Success'),
(18,'Net Banking',6497.00,'2025-03-18','Failed'),
(19,'Debit Card',2397.00,'2025-03-19','Success'),
(20,'Credit Card',65999.00,'2025-03-20','Success'),
(21,'UPI',2998.00,'2025-03-22','Pending'),
(22,'Debit Card',5697.00,'2025-03-23','Success'),
(23,'Credit Card',7998.00,'2025-03-24','Success'),
(24,'Cash on Delivery',4797.00,'2025-03-25','Success'),
(25,'UPI',83498.00,'2025-03-26','Pending'),
(26,'Net Banking',4597.00,'2025-03-27','Success'),
(27,'Debit Card',5998.00,'2025-03-28','Success'),
(28,'Credit Card',66798.00,'2025-03-29','Success'),
(29,'UPI',8998.00,'2025-03-30','Pending'),
(30,'Net Banking',70798.00,'2025-03-31','Success'),
(31,'Debit Card',2996.00,'2025-04-01','Success'),
(32,'Credit Card',13997.00,'2025-04-02','Pending'),
(33,'UPI',5498.00,'2025-04-03','Success'),
(34,'Net Banking',3397.00,'2025-04-04','Success'),
(35,'Cash on Delivery',2595.00,'2025-04-05','Failed'),
(36,'Credit Card',8298.00,'2025-04-06','Success'),
(37,'UPI',82498.00,'2025-04-07','Pending'),
(38,'Debit Card',2897.00,'2025-04-08','Success'),
(39,'Net Banking',2797.00,'2025-04-09','Success'),
(40,'Credit Card',65999.00,'2025-04-10','Success'),
(41,'UPI',5498.00,'2025-04-11','Success'),
(42,'Debit Card',4397.00,'2025-04-12','Pending'),
(43,'Credit Card',73498.00,'2025-04-13','Success'),
(44,'UPI',7397.00,'2025-04-14','Failed'),
(45,'Net Banking',8898.00,'2025-04-15','Success'),
(46,'Credit Card',83997.00,'2025-04-16','Success'),
(47,'UPI',5498.00,'2025-04-17','Pending'),
(48,'Debit Card',7097.00,'2025-04-18','Success'),
(49,'Credit Card',66199.00,'2025-04-19','Success'),
(50,'UPI',5497.00,'2025-04-20','Success');

SELECT * FROM PAYMENT;

-- (THIS IS WHERE THE DATA ANALYSIS STARTS ~) 

SELECT * FROM CUSTOMER;

SELECT * FROM PRODUCT WHERE PRICE > 1000;

SELECT * FROM PRODUCT WHERE PRICE BETWEEN 500 AND 3000;

SELECT * FROM CUSTOMER WHERE CITY = 'Hyderabad';

SELECT * FROM ORDERS WHERE ORDER_DATE > '2025-01-01';

SELECT * FROM PRODUCT ORDER BY PRICE DESC;

SELECT * FROM PRODUCT ORDER BY PRICE DESC LIMIT 5;

SELECT DISTINCT CITY FROM CUSTOMER;

SELECT * FROM PRODUCT WHERE P_NAME LIKE "S%";

SELECT * FROM CUSTOMER WHERE EMAIL LIKE "%gmail%";

SELECT COUNT(*) FROM CUSTOMER;
 
SELECT COUNT(STOCK) FROM PRODUCT;
 
SELECT AVG(PRICE) FROM PRODUCT;
 
SELECT MAX(PRICE) FROM PRODUCT;
 
SELECT MIN(PRICE) FROM PRODUCT;
 
SELECT SUM(AMOUNT) FROM PAYMENT WHERE STATUS = "success";
 
SELECT SUM(STOCK) FROM PRODUCT;
 
SELECT CAT_ID, COUNT(*) AS PRODUCTS FROM PRODUCT GROUP BY CAT_ID;
 
SELECT C_ID, COUNT(*) AS CUSTOMERS_ORDER FROM ORDERS WHERE STATUS <> "cancelled" GROUP BY C_ID;
 
-- ABOUT TO START JOIN NOW -- 
 
SELECT C.CITY, COUNT(O.O_ID) AS CITY_ORDERS FROM CUSTOMER C JOIN ORDERS O ON C.C_ID = O.O_ID GROUP BY C.CITY;
 
SELECT P.CAT_ID, SUM(O.QUANTITY*O.PRICE) AS REVENUE FROM ORDER_ITEM O JOIN PRODUCT P ON P.P_ID = O.P_ID GROUP BY P.CAT_ID;
 
SELECT CAT_ID, ROUND(AVG(PRICE),2) FROM PRODUCT GROUP BY CAT_ID;
 
SELECT CITY,COUNT(*)  FROM CUSTOMER GROUP BY CITY HAVING COUNT(*) > 1;
 
SELECT * FROM ORDERS JOIN CUSTOMER ON ORDERS.C_ID = CUSTOMER.C_ID;
 
SELECT * FROM PAYMENT JOIN ORDERS ON PAYMENT.O_ID = ORDERS.O_ID;
 
SELECT ORDERS.O_ID,PAYMENT.AMOUNT,CUSTOMER.NAME FROM ORDERS JOIN CUSTOMER ON ORDERS.C_ID = CUSTOMER.C_ID JOIN PAYMENT ON PAYMENT.O_ID = ORDERS.O_ID;

SELECT ORDER_ITEM.O_ID, PRODUCT.P_NAME, ORDER_ITEM.QUANTITY, ORDER_ITEM.QUANTITY * ORDER_ITEM.PRICE AS TOTAL_BILL
FROM ORDER_ITEM
JOIN PRODUCT
ON ORDER_ITEM.P_ID = PRODUCT.P_ID;

SELECT ORDERS.O_ID, CUSTOMER.NAME, ORDERS.ORDER_DATE, ORDERS.STATUS
FROM ORDERS
JOIN CUSTOMER
ON ORDERS.C_ID = CUSTOMER.C_ID; 

SELECT O.O_ID, C.NAME, SUM(OI.QUANTITY*OI.PRICE) AS REVENUE
FROM ORDERS O
JOIN CUSTOMER C
ON O.C_ID = C.C_ID
JOIN ORDER_ITEM OI
ON OI.O_ID = O.O_ID
GROUP BY O.O_ID;

SELECT O.O_ID, C.NAME, O.ORDER_DATE, O.STATUS
FROM ORDERS O
JOIN CUSTOMER C 
ON O.C_ID = C.C_ID WHERE O.STATUS = "PENDING";

SELECT O.O_ID, C.NAME, O.ORDER_DATE, O.STATUS
FROM ORDERS O
JOIN CUSTOMER C 
ON O.C_ID = C.C_ID WHERE O.STATUS = "CANCELLED";

SELECT PRODUCT.P_NAME AS HIGHEST_PRICED_PRODUCT, PRODUCT.PRICE FROM PRODUCT WHERE PRICE >= (SELECT MAX(PRICE) FROM PRODUCT);

SELECT PRODUCT.P_NAME AS LOWEST_PRICED_PRODUCT, PRODUCT.PRICE FROM PRODUCT WHERE PRICE <= (SELECT MIN(PRICE) FROM PRODUCT);

SELECT C_ID, NAME FROM CUSTOMER WHERE C_ID NOT IN (SELECT C_ID FROM ORDERS);

SELECT P_ID, P_NAME FROM PRODUCT WHERE P_ID NOT IN (SELECT P_ID FROM ORDER_ITEM); 

SELECT C.C_ID, C.NAME, SUM(OI.QUANTITY * OI.PRICE) AS TOTAL_SPENDING
FROM CUSTOMER C
    JOIN ORDERS O ON O.C_ID = C.C_ID
    JOIN ORDER_ITEM OI ON O.O_ID = OI.O_ID
GROUP BY C.C_ID, C.NAME
HAVING SUM(OI.QUANTITY * OI.PRICE) > (
        SELECT AVG(TOTAL_SPENDING)
        FROM (
                SELECT SUM(OI2.QUANTITY * OI2.PRICE) AS TOTAL_SPENDING
                FROM ORDERS O2
                    JOIN ORDER_ITEM OI2 ON OI2.O_ID = O2.O_ID
                GROUP BY O2.C_ID
            ) AS CUSTOMER_TOTAL
    );

SELECT P_ID, P_NAME FROM PRODUCT WHERE PRICE > (SELECT AVG(PRICE) FROM PRODUCT);

SELECT CAT_ID, CAT_NAME FROM CATEGORIES JOIN PRODUCT ON PRODUCT.CAT_ID = CATEGORIES.CAT_ID;

SELECT CAT_ID, CAT_NAME FROM CATEGORIES 
WHERE CAT_ID IN (SELECT CAT_ID FROM(SELECT COUNT(*) AS NPRODUCTS FROM PRODUCT
GROUP BY CAT_ID ORDER BY NPRODUCTS DESC LIMIT 1) AS TOP_CATEGORY);

-- 432