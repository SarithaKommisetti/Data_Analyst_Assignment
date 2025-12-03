CREATE DATABASE clinic_data;

USE clinic_data;

CREATE TABLE clinics(
cid VARCHAR(50) PRIMARY key,
clinic_name VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
country VARCHAR(50));

CREATE TABLE customer(
uid VARCHAR(50) PRIMARY key,
name VARCHAR(50),
mobile BIGINT
); 

CREATE TABLE clinic_sales(
oid VARCHAR(50) PRIMARY key,
uid VARCHAR(50),
cid VARCHAR(50),
amount INT,
datetime DATETIME,
sales_channel VARCHAR(50)
); 

CREATE TABLE expenses(
eid VARCHAR(50) PRIMARY KEY,
cid VARCHAR(50),
description VARCHAR(300),
amount INT,
datetime DATETIME
);

INSERT INTO clinics (cid, clinic_name, city, state, country)
VALUES 
('c1', 'Rohit clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'Priya clinic', 'Mumbai', 'Maharastra', 'India'),
('c3', 'Siddharth clinic', 'Kochi', 'Kerala', 'India'),
('c4', 'Saritha clinic', 'Bangalore', 'Karnataka', 'India'),
('c5', 'Manikanta clinic', 'Chennai', 'Tamil Nadu', 'India'),
('c6', 'Manvitha clinic', 'Vishakapatnam','Andhra Pradhesh','India');

INSERT INTO customer (uid, name, mobile)
VALUES
('u101', 'Rohit', 903562585),
('u102', 'Priya', 959359012),
('u103', 'Siddharth', 8903758257),
('u104', 'Saritha', 6893602643),
('u105', 'Manikanta', 8390284628),
('u106', 'Manvitha', 7012865932);

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel)
VALUES
('o1','u101','c1', 1500, '2020-10-26 12:03:22', 'Rohit'),
('o2', 'u102', 'c2', 2500, '2020-09-02 10:12:30', 'Priya'),
('o3', 'u103', 'c3', 1800, '2021-11-10 02:10:12', 'Saritha'),
('o4', 'u104', 'c4', 2200, '2021-10-10 04:11:10', 'Siddharth'),
('o5', 'u105', 'c5',3000, '2022-12-09 09:10:13', 'Manikanta'),
('o6', 'u106', 'c6', 1600, '2022-02-12 11:02:18', 'Manvitha'); 

INSERT INTO expenses (eid, cid, description, amount, datetime)
VALUES
('e1','c1','First_aid_supplies', 500, '2020-10-26 12:03:22'),
('e2','c2','Headache', 1500, '2020-09-02 10:12:30'),
('e3','c3','Cough and Cold', 800, '2021-11-10 02:10:12'),
('e4','c4','Fever', 1200, '2021-10-10 04:11:10'),
('e5','c5','Fever and Cold', 2000, '2022-12-09 09:10:13'),
('e6','c6','Body Pains', 600, '2022-02-12 11:02:18');
