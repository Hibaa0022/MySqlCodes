
CREATE DATABASE Shop;
USE Shop;


CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName   CHAR(100) ,
    phone           CHAR(20),
    address         CHAR(255),
    city            CHAR(50)
);


CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    employeeName   CHAR(100) ,
    extension      CHAR(10),
    email         CHAR(100),
    jobTitle       CHAR(50),
    reportsTo      INT, 
    FOREIGN KEY (reportsTo) REFERENCES employees(employeeNumber)
);


CREATE TABLE products (
    productCode    CHAR(15) PRIMARY KEY,
    productName     CHAR(100),
    productLine     CHAR(50),
    quantityInStock INT ,
    buyPrice        DECIMAL,
    MSRP            DECIMAL
    );


CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate   DATE,
    requiredDate DATE,
    shippedDate DATE,
    status    CHAR(15),
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);


CREATE TABLE orderdetails (
    orderNumber     INT,
    productCode     CHAR(15),
    quantityOrdered INT ,
    priceEach       DECIMAL,
    PRIMARY KEY (orderNumber, productCode),
    FOREIGN KEY (orderNumber) REFERENCES orders(orderNumber),
    FOREIGN KEY (productCode) REFERENCES products(productCode)
);


CREATE TABLE payments (
    paymentID INT PRIMARY key,
    customerNumber INT ,
    checkNumber CHAR(20),
    paymentDate DATE ,
    amount DECIMAL,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);


CREATE TABLE productlines (
    productLineName CHAR(50) PRIMARY KEY,
    description CHAR(255)
);


INSERT INTO productlines (productLineName, description)
VALUES
('Electronics', 'Electronic gadgets and devices'),
('Accessories', 'Computer accessories');



INSERT INTO customers (customerNumber, customerName, phone, address, city)
VALUES
(101, 'Ahmad Traders', '555-0101', '123 Main St', 'Lahore'),
(102, 'Babar Goods', '555-0102', '456 Oak Ave', 'Karachi'),
(103, 'Cypher Services', '555-0103', '789 Pine Ln', 'Islamabad');

INSERT INTO employees (employeeNumber, employeeName, extension, email, jobTitle, reportsTo)
VALUES
(1001, 'Ali Khan', 'x101', 'ali.k@shop.com', 'President','1000' ),
(1002, 'Sara Ahmed', 'x102', 'sara.a@shop.com', 'Sales Manager', 1001),
(1003, 'Umer Tariq', 'x103', 'umer.t@shop.com', 'Sales Rep', 1002);


INSERT INTO products (productCode, productName, productLine, quantityInStock, buyPrice, MSRP)
VALUES
('S10_1001', 'Laptop Pro 15', 'Electronics', 50, 1200.00, 1599.99),
('S10_2002', 'Wireless Mouse X', 'Accessories', 150, 15.00, 29.99),
('S10_3003', 'Mechanical Keyboard', 'Accessories', 75, 45.00, 79.99);

INSERT INTO orders (orderNumber, orderDate, requiredDate, shippedDate, status, customerNumber)
VALUES
(10101, '2025-10-01', '2025-10-10', '2025-10-02', 'Shipped', 101),
(10102, '2025-10-05', '2025-10-15', NULL, 'In Process', 102);


INSERT INTO orderdetails (orderNumber, productCode, quantityOrdered, priceEach)
VALUES
(10101, 'S10_1001', 1, 1599.99),
(10101, 'S10_2002', 2, 29.99),
(10102, 'S10_3003', 5, 79.99);


INSERT INTO payments (customerNumber, checkNumber, paymentDate, amount)
VALUES
(101, 'CHK-20251003', '2025-10-03', 1659.97),
(102, 'CHK-20251006', '2025-10-06', 150.00);


SELECT
    C.customerName,
    C.customerNumber,
    C.phone,
    P.checkNumber
FROM
    customers C
JOIN payments P ON C.customerNumber = P.customerNumber;


SELECT
    O.orderNumber,
    OD.quantityOrdered,
    OD.priceEach,
    P.productName,
    P.productCode
FROM
    orderdetails OD
INNER JOIN orders O ON OD.orderNumber = O.orderNumber
INNER JOIN products P ON OD.productCode = P.productCode;


SELECT
    PL.productLineName,
    P.productName,
    P.productCode
FROM
    products P
RIGHT JOIN productlines PL ON P.productLine = PL.productLineName;


SELECT
    P.productName,
    OD.quantityOrdered,
    OD.priceEach
FROM
    customers C
JOIN orders O ON C.customerNumber = O.customerNumber
JOIN orderdetails OD ON O.orderNumber = OD.orderNumber
JOIN products P ON OD.productCode = P.productCode
WHERE
    C.customerNumber = 101;
    
    
//lab task 14 

update employees
Set employeeName = 'hiba zulfiqar'
where employeeNumber = 'x101';



UPDATE customers
SET customerName = 'NewCustomerName'
WHERE customerNumber = (
    SELECT customerNumber
    FROM orders
    WHERE orderNumber = 10101
);


SELECT orderNumber, 'Order', NULL, NULL
FROM orders
UNION
SELECT orderNumber, 'OrderDetail', productCode, quantityOrdered
FROM orderdetails;


SELECT employeeName, extension
FROM employees
WHERE extension = 'x101'
UNION
SELECT 'No Employee', 'x101';
