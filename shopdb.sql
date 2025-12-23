

CREATE DATABASE shopdb;
USE shopdb;



CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Hiba', 'Lahore', 'Pakistan'),
(2, 'Ali', 'Karachi', 'Pakistan'),
(3, 'John', 'New York', 'USA');




CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

INSERT INTO orders VALUES
(101, '2024-01-05', 1),
(102, '2024-01-10', 2),
(103, '2024-01-12', 3);




CREATE TABLE orderdetails (
    orderNumber INT,
    productCode VARCHAR(20),
    quantityOrdered INT,
    priceEach DECIMAL(10,2),
    PRIMARY KEY (orderNumber, productCode),
    FOREIGN KEY (orderNumber) REFERENCES orders(orderNumber)
);

INSERT INTO orderdetails VALUES
(101, 'P01', 5, 200),
(101, 'P02', 3, 150),
(102, 'P01', 10, 200),
(103, 'P03', 2, 500);



CREATE TABLE payments (
    customerNumber INT,
    checkNumber VARCHAR(20),
    paymentDate DATE,
    amount DECIMAL(10,2),
    PRIMARY KEY (checkNumber),
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

INSERT INTO payments VALUES
(1, 'CHK001', '2024-01-12', 3000),
(2, 'CHK002', '2024-01-14', 1500),
(3, 'CHK003', '2024-01-15', 4500);





DELIMITER $$

CREATE PROCEDURE add_new_customer(
    IN p_customerName VARCHAR(50),
    IN p_city VARCHAR(50),
    IN p_country VARCHAR(50)
)
BEGIN
    INSERT INTO customers (customerName, city, country)
    VALUES (p_customerName, p_city, p_country);
END $$

DELIMITER ;

CALL add_new_customer('Sana', 'Islamabad', 'Pakistan');
SELECT * FROM customers;



DELIMITER $$

CREATE PROCEDURE avg_quantity_ordered()
BEGIN
    SELECT AVG(quantityOrdered) AS AverageQuantity
    FROM orderdetails;
END $$

DELIMITER ;
CALL avg_quantity_ordered();




DELIMITER $$

CREATE PROCEDURE total_payment_amount()
BEGIN
    DECLARE totalAmt DECIMAL(10,2);

    SELECT SUM(amount) INTO totalAmt
    FROM payments;

    SELECT totalAmt AS TotalAmount;
END $$

DELIMITER ;
CALL total_payment_amount();




DELIMITER $$

CREATE PROCEDURE get_customer_by_name(IN p_name VARCHAR(50))
BEGIN
    SELECT *
    FROM customers
    WHERE customerName IN (p_name);
END $$

DELIMITER ;
CALL get_customer_by_name('Hiba');



SHOW PROCEDURE STATUS
WHERE Db = 'shopdb';
