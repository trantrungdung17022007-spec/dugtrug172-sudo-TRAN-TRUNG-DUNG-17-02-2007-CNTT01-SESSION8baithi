CREATE DATABASE db_BookStoreDB;
USE db_BookStoreDB;

CREATE TABLE Category (
	category_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    category_name VARCHAR (100) NOT NULL,
    description VARCHAR (255) 
    
);

CREATE TABLE Book (
	book_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL ,
    title VARCHAR (150) NOT NULL ,
	status  INT DEFAULT (1) ,
    publish DATE,
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
	order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL, 
	customer_name VARCHAR(200) NOT NULL ,
     book_id INT ,
     order_date DATE,
     delivery_date DATE,
     CONSTRAINT FK_Book_Order FOREIGN KEY (book_id) 
        REFERENCES book(id) ON DELETE CASCADE,
);

INSERT INTO category ( category_id, category_name , description) 
VALUES 
	(1, "IT & Tech" , "Sách lập trình" ),
    (2, "Business", "Sách kinh doanh"),
    (3,"Novel","Tiểu thuyết");

