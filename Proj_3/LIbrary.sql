CREATE DATABASE book_store;

USE book_store;

CREATE TABLE books(
id INT PRIMARY KEY NOT NULL,
title VARCHAR(100) NOT NULL,
author VARCHAR(100),
category VARCHAR(20),
price INT CHECK(price > 0),
stock INT CHECK(stock > 0),
rating DECIMAL(2,1));

INSERT INTO books(id, title, author, category, price, stock, rating)
VALUES
(1,'Atomic Habits','James Clear','Self Help',550,30,4.9),
(2,'Deep Work','Cal Newport','Productivity',450,20,4.8),
(3,'Clean Code','Robert Martin','Programming',900,15,4.9),
(4,'The Alchemist','Paulo Coelho','Fiction',350,40,4.7),
(5,'Rich Dad Poor Dad','Robert Kiyosaki','Finance',500,25,4.8),
(6,'The Psychology of Money','Morgan Housel','Finance',600,18,4.9),
(7,'Harry Potter','J.K. Rowling','Fantasy',700,35,4.9),
(8,'The Hobbit','J.R.R. Tolkien','Fantasy',650,28,4.8),
(9,'SQL Cookbook','Anthony Molinaro','Programming',850,12,4.7),
(10,'Think and Grow Rich','Napoleon Hill','Self Help',400,22,4.6),
(11,'Ikigai','Hector Garcia','Self Help',480,27,4.8),
(12,'The Pragmatic Programmer','Andrew Hunt','Programming',950,10,4.9),
(13,'Zero to One','Peter Thiel','Business',520,19,4.7),
(14,'Start With Why','Simon Sinek','Business',580,17,4.8),
(15,'1984','George Orwell','Fiction',380,45,4.8);

SELECT * FROM books;

SELECT * FROM books WHERE category = "programming";

SELECT title, price FROM books WHERE price > 600;

SELECT title, rating FROM books WHERE rating > 4.8;

SELECT stock, title FROM books WHERE stock < 20;

SELECT category, COUNT(*) FROM books GROUP BY category;

SELECT category, AVG(price) FROM books GROUP BY category;

SELECT category, MAX(price) AS MAX_price FROM books GROUP BY category;

SELECT category, MIN(price) AS min_price FROM books GROUP BY category;

SELECT category, SUM(price) AS total_price FROM books GROUP BY category;

SELECT category,AVG(price) AS average_price FROM books GROUP BY category HAVING average_price > 600;

SELECT category, COUNT(*) AS MAX_BOOKS FROM books GROUP BY category HAVING MAX_BOOKS > 2;

SELECT category, SUM(stock) AS Stock FROM books GROUP BY category HAVING Stock > 50;

SELECT category, MAX(rating) AS RATINGS FROM books GROUP BY category HAVING RATINGS > 4.8;

SELECT category, SUM(price) AS Max_prices FROM books GROUP BY category HAVING Max_prices > 1500;

SELECT category, AVG(price) FROM books WHERE rating>4.7 GROUP BY category ;

SELECT category, SUM(stock) AS Total_stock FROM books WHERE stock>15 GROUP BY category HAVING Total_stock > 40; 

SELECT category FROM books WHERE price>500 GROUP BY category HAVING AVG(rating)> 4.7;

SELECT category, AVG(price) AS highest_average_price FROM books GROUP BY category ORDER BY highest_average_price DESC LIMIT 3;

SELECT category, AVG(price) AS lowest_avg_price FROM books GROUP BY category ORDER BY AVG(price) LIMIT 3;

SELECT category, stock AS least_Stock FROM books ORDER BY stock limit 1;

SELECT category, SUM(stock) AS max_stock FROM books GROUP BY category ORDER BY max_stock DESC;

SELECT * FROM books ORDER BY rating desc;