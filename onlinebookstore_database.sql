-- create database
CREATE DATABASE onlineBookstore;
USE onlineBookstore;

CREATE TABLE books(
	 Book_ID INT PRIMARY KEY AUTO_INCREMENT,
     Title VARCHAR(100),
     Author VARCHAR(100),
     Genre VARCHAR(50),
     Published_Year INT,
     Price NUMERIC(10,2),
     Stock INT
);

CREATE TABLE customers(
      Customer_ID INT, 
      Name VARCHAR(100),
      Email VARCHAR(100),
      Phone VARCHAR(15),
      City VARCHAR(50),
      Country VARCHAR(150)
);

CREATE TABLE orders(
     Order_ID INT,
     Customer_ID INT REFERENCES customers(Customer_ID),
     Book_ID INT REFERENCES books(Book_ID),
     Order_DATE DATE ,
     Quantity INT,
     Total_Amount NUMERIC(10,2)

);