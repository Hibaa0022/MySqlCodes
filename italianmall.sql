
CREATE DATABASE IF NOT EXISTS italian_mart;
USE italian_mart;


CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(50) NOT NULL
);


INSERT INTO users (username, password)
VALUES ('Hiba Firdos', '123');



CREATE TABLE grocery_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100),
    price INT,
    quantity INT,
    brand VARCHAR(100)
);

INSERT INTO grocery_items (item_name, price, quantity, brand) VALUES
('hiba', 350, 50, 'Barilla'),
('Olive Oil', 1200, 30, 'Bertolli'),
('Pasta', 350, 50, 'Barilla'),
('Tomato Sauce', 450, 40, 'Mutti'),
('Cheese Block', 850, 25, 'Galbani'),
('Coffee Beans', 1600, 15, 'Lavazza'),
('Rice (1kg)', 300, 60, 'Italian Gold'),
('Sugar (1kg)', 220, 50, 'SweetCo'),
('Salt (1kg)', 80, 70, 'Himalaya'),
('Black Pepper', 250, 40, 'CasaPure'),
('Milk Pack', 180, 90, 'Milano'),
('Butter', 450, 35, 'GoldFarm'),
('Green Tea', 550, 20, 'Aromi'),
('Spaghetti', 380, 50, 'RomaPasta'),
('Ketchup', 270, 30, 'Heinz'),
('Flour (1kg)', 160, 45, 'ClassicChef');



CREATE TABLE skincare_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100),
    price INT,
    quantity INT,
    brand VARCHAR(100)
);

INSERT INTO skincare_items (item_name, price, quantity, brand) VALUES
('Face Wash', 650, 20, 'Nivea'),
('Sunscreen', 1200, 18, 'Neutrogena'),
('Moisturizer', 900, 22, 'CeraVe'),
('Face Serum', 2500, 10, 'The Ordinary'),
('Lip Balm', 350, 40, 'Maybelline'),
('Face Mask', 450, 25, 'Garnier'),
('Hand Cream', 300, 30, 'Vaseline'),
('Body Lotion', 750, 20, 'Dove'),
('Makeup Remover', 550, 18, 'Bioderma'),
('Toner', 800, 15, 'Pixi'),
('Scrub', 500, 22, 'Himalaya'),
('Aloe Gel', 450, 28, 'NatureFresh'),
('Night Cream', 1600, 12, 'Olay'),
('Hair Serum', 900, 15, 'L''Oréal'),
('Cleanser', 720, 20, 'Simple');



CREATE TABLE bakery_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100),
    price INT,
    quantity INT,
    expiry_date VARCHAR(30)
);

INSERT INTO bakery_items (item_name, price, quantity, expiry_date) VALUES
('Croissant', 200, 12, '18-Jan-2025'),
('Garlic Bread', 350, 15, '18-Jan-2025'),
('Chocolate Cake', 1500, 5, '18-Jan-2025'),
('Donut', 120, 30, '18-Jan-2025'),
('Pizza Slice', 250, 10, '18-Jan-2025'),
('Cupcake', 180, 20, '18-Jan-2025'),
('Brownie', 220, 18, '18-Jan-2025'),
('French Bread', 300, 15, '18-Jan-2025'),
('Cheese Roll', 150, 22, '18-Jan-2025'),
('Puff Pastry', 130, 25, '18-Jan-2025'),
('Banana Bread', 450, 10, '18-Jan-2025'),
('Muffin', 170, 24, '18-Jan-2025'),
('Cream Bun', 190, 18, '18-Jan-2025'),
('Apple Pie', 850, 6, '18-Jan-2025'),
('Focaccia', 300, 14, '18-Jan-2025');

SET SQL_SAFE_UPDATES = 0;
UPDATE grocery_items
SET item_name = 'Olive oil'
WHERE item_name = 'hiba';
SET SQL_SAFE_UPDATES = 1;