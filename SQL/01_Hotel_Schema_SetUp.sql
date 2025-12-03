CREATE DATABASE hotel_data;

USE hotel_data;
CREATE TABLE users(
user_id INT PRIMARY key,
name VARCHAR(50),
phone_number BIGINT,
mail_id VARCHAR(50),
billing_address VARCHAR(100)); 

CREATE TABLE bookings(
booking_id INT PRIMARY key,
booking_date DATE,
room_no INT,
user_id INT
); 

CREATE TABLE booking_commercials(
id INT PRIMARY key,
booking_id INT,
bill_id VARCHAR(60),
bill_date DATE,
item_id INT,
item_quantity FLOAT
); 

CREATE TABLE items(
item_id INT,
item_name VARCHAR(30),
item_rate INT
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address)
VALUES 
(1, 'Rohit', 9876543210, 'rohit@gmail.com', 'Hyderabad'),
(2, 'Priya', 9123456780, 'priya@gmail.com', 'Mumbai'),
(3, 'Siddharth', 9988776655, 'siddharth@gmail.com', 'Kochi'),
(4, 'Saritha', 9090909090, 'saritha@example.com', 'Bangalore'),
(5, 'Manikanta', 9876001234, 'manikanta@example.com','Chennai'),
(6, 'Manvitha', 9873001534, 'manvitha@example.com','Coimbatore');

INSERT INTO bookings (booking_id, booking_date, room_no, user_id)
VALUES
(101, '2021-09-23', 205, 1),
(102, '2021-09-24', 210, 2),
(103, '2021-11-07', 125, 3),
(104, '2021-11-06', 124, 4),
(105, '2021-12-05', 315, 5),
(106, '2021-12-04', 314, 6);

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity)
VALUES
(1, 101, 'B001', '2021-09-26', 10, 3),
(2, 102, 'B001', '2021-09-26', 11, 0.5),
(3, 103, 'B002', '2021-11-10', 12, 1),
(4, 104, 'B002', '2021-11-10', 13, 2),
(5, 105, 'B003', '2021-12-09', 14, 2),
(6, 106,  'B003', '2021-12-09', 15, 8); 

INSERT INTO items (item_id, item_name, item_rate)
VALUES
(10, 'Tawa Paratha', 60),
(11, 'Mix Veg', 100),
(12, 'Orange Juice', 50),
(13, 'Dinner Meal', 200),
(14,'Ice Cream',100),
(15,'Butter Non','120');
