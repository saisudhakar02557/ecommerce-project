-- Create the database
CREATE DATABASE e_commerce;

-- Select the database
USE e_commerce;

-- Create tables
CREATE TABLE users (
    userId INT(5) AUTO_INCREMENT PRIMARY KEY,
    fname VARCHAR(30) NOT NULL,
    lname VARCHAR(30) NOT NULL,
    email VARCHAR(50),
    password VARCHAR(200),
    isAdmin BOOL,
    createdDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    productId INT(5) AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    description TINYTEXT,
    price DECIMAL(10,2),
    createdDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shopingCart (
    userId INT(5),
    productId INT(5),
    quantity INT,
    PRIMARY KEY (userId, productId)
);

CREATE TABLE orders (
    orderId INT(10) AUTO_INCREMENT PRIMARY KEY,
    userId INT(5),
    address VARCHAR(500),
    totalPrice DECIMAL(10,2),
    createdDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE productsInOrder (
    orderId INT(5),
    productId INT(5),
    quantity INT,
    totalPrice DECIMAL(10,2),
    PRIMARY KEY (orderId, productId)
);

-- Foreign keys
ALTER TABLE shopingCart
ADD FOREIGN KEY (userId) REFERENCES users(userId),
ADD FOREIGN KEY (productId) REFERENCES product(productId);

ALTER TABLE orders
ADD FOREIGN KEY (userId) REFERENCES users(userId);

ALTER TABLE productsInOrder
ADD FOREIGN KEY (orderId) REFERENCES orders(orderId),
ADD FOREIGN KEY (productId) REFERENCES product(productId);



-- Insert products
INSERT INTO product (name, description, price)
VALUES
('Wireless Mouse', 'Ergonomic 2.4GHz wireless mouse with USB receiver', 19.99),
('Mechanical Keyboard', 'RGB backlit mechanical keyboard with blue switches', 49.99),
('Bluetooth Headphones', 'Noise-cancelling over-ear wireless headphones', 89.99),
('USB-C Charger', 'Fast 25W USB-C wall charger', 14.99),
('Laptop Stand', 'Adjustable aluminum laptop stand for desk', 29.99),
('Smartwatch', 'Fitness tracking smartwatch with heart-rate monitor', 59.99),
('Portable SSD', '500GB high-speed USB-C portable solid-state drive', 79.99),
('Gaming Chair', 'Comfortable ergonomic gaming chair with lumbar support', 129.99),
('LED Desk Lamp', 'Dimmable LED desk lamp with touch controls', 24.99),
('4K Monitor', '27-inch 4K UHD display with HDR', 299.99);
