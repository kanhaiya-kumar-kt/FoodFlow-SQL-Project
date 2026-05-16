CREATE DATABASE FoodFlow;
USE FoodFlow;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    role_name VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE RestaurantTables (
    table_id INT PRIMARY KEY AUTO_INCREMENT,
    table_number INT,
    capacity INT,
    status VARCHAR(20)
);

CREATE TABLE Menu (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    table_id INT,
    order_date DATETIME,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (table_id) REFERENCES RestaurantTables(table_id)
);

CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES Menu(item_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customers (customer_name, phone, city)
VALUES
('Rahul', '9876543210', 'Hyderabad'),
('Sneha', '9123456780', 'Vijayawada'),
('Arjun', '9988776655', 'Guntur');

INSERT INTO Employees (employee_name, role_name, salary)
VALUES
('Ramesh', 'Chef', 40000),
('Priya', 'Manager', 55000),
('Kiran', 'Waiter', 20000);

INSERT INTO RestaurantTables (table_number, capacity, status)
VALUES
(1, 4, 'Available'),
(2, 6, 'Occupied'),
(3, 2, 'Available');

INSERT INTO Menu (item_name, category, price)
VALUES
('Chicken Biryani', 'Main Course', 250),
('Paneer Butter Masala', 'Main Course', 220),
('Veg Fried Rice', 'Chinese', 180),
('Coke', 'Beverage', 50);

INSERT INTO Orders (customer_id, table_id, order_date, total_amount)
VALUES
(1, 2, NOW(), 300),
(2, 1, NOW(), 450);

INSERT INTO OrderDetails (order_id, item_id, quantity, subtotal)
VALUES
(1, 1, 1, 250),
(1, 4, 1, 50),
(2, 2, 2, 440);

INSERT INTO Payments (order_id, payment_method, payment_status)
VALUES
(1, 'UPI', 'Paid'),
(2, 'Cash', 'Pending');

SELECT * FROM Orders;

SELECT
    Customers.customer_name,
    Orders.order_id,
    Orders.total_amount
FROM Customers
JOIN Orders
ON Customers.customer_id = Orders.customer_id;

SELECT * FROM Menu
ORDER BY price DESC
LIMIT 1;

SELECT SUM(total_amount) AS Total_Revenue
FROM Orders;

SELECT *
FROM Payments
WHERE payment_status = 'Pending';

SELECT table_number, status
FROM RestaurantTables;


CREATE TRIGGER update_table_status
AFTER INSERT ON Orders
FOR EACH ROW
UPDATE RestaurantTables
SET status = 'Occupied'
WHERE table_id = NEW.table_id;