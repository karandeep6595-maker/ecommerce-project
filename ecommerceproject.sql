
SHOW DATABASES;

CREATE DATABASE ecommerce_project;

USE ecommerce_project;
# creating tables
CREATE TABLE Customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(20) NOT NULL,
price INT NOT NULL,
stock INT DEFAULT 0
);

CREATE TABLE Orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
product_id INT,
order_date DATE,
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
payment_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
amount INT NOT NULL,
payment_status VARCHAR(20), 
FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
# insertion

INSERT INTO Customers (first_name, email)
VALUES
("Karan", "karan123@xmail.com"),
("Gunveer", "gunveer456@xmail.com"),
("Mark", "mark11@xmail.com"),
("Rishi", "rishi121@xmail.com"),
("Lana", "Lana34@xmail.com")
;

INSERT INTO Products (product_name, price, stock)
VALUES
("AirPodsPro", 199, 15),
("iPhone17", 799, 21),
("PlayStation5", 500, 3),
("XBOX ONE", 389, 7),
("iPad Air", 498, 25)
;
USE ecommerce_project;

INSERT INTO Orders (customer_id, product_id, order_date) 
VALUES
(3,2,"2026-02-20"),
(1,5,"2026-03-19"),
(1,2,"2026-03-20"),
(4,1,"2025-06-17"),
(2,3,"2024-09-19"),
(3,4,"2026-02-11")
;
SELECT * FROM Orders;
INSERT INTO Payments (order_id, amount, payment_status)
VALUES
(1,799,"complete"),
(2,498,"Pending"),
(3,799,"complete"),
(4,199,"complete"),
(5,500,"complete"),
(6,389,"failed")
;

# updation
UPDATE Products SET price = 225 WHERE product_name= "AirPodsPro";

# Deletion

DELETE FROM Payments WHERE payment_status= "failed"; 
DELETE FROM Orders WHERE order_date= "2026-02-11"; 

# Joins
SELECT
Customers.first_name,
Orders.order_date,
Payments.payment_status
FROM
Customers
INNER JOIN
Orders ON Customers.customer_id = Orders.customer_id 
INNER JOIN 
Payments ON Orders.order_id = Payments.order_id;

# aggregation

SELECT SUM(price) AS total_product_value FROM Products;









   





















 
 
 
 





