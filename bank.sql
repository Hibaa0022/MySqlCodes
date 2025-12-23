CREATE DATABASE Bank;
USE Bank;
CREATE TABLE Branch (
branchNo CHAR(4), 
street VARCHAR(25), city VARCHAR(15), 
postcode VARCHAR(10));

CREATE TABLE Staff (
staffNo CHAR(4) PRIMARY KEY, 
fName VARCHAR(10), 
lName VARCHAR(10), 
position VARCHAR(10), 
sex CHAR(1), 
DOB DATE, salary DECIMAL(8,2), 
branchNo CHAR(4)
);

INSERT INTO Branch VALUES ('B001', '22 Deer Rd', 'London', 'SW1 4EH');
INSERT INTO Branch VALUES ('B002', '16 Argyll St', 'Aberdeen', 'AB2 3SU');
INSERT INTO Branch VALUES ('B003', '163 Main St', 'Glasgow', 'G11 9QX');
INSERT INTO Branch VALUES ('B004', '32 Manse Rd', 'Bristol', 'BS99 1NZ');
INSERT INTO Staff VALUES ('S001', 'John', 'White', 'Manager', 'M', '1965-10-01', 30000, 'B001');
INSERT INTO Staff VALUES ('S002', 'Ann', 'Beech', 'Assistant', 'F', '1970-12-12', 12000, 'B003');
INSERT INTO Staff VALUES ('S003', 'David', 'Ford', 'Supervisor', 'M', '1968-03-24', 18000, 'B002');

SELECT fName, lName, position FROM Staff;

SELECT fName, lName FROM Staff WHERE position = 'Manager';
SELECT fName, lName, salary FROM Staff WHERE salary > 15000;
SELECT * FROM Branch WHERE city = 'London';
