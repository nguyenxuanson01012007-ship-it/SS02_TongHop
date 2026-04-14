CREATE DATABASE book_shop;

USE book_shop;

CREATE TABLE book (
	book_id CHAR(5) PRIMARY KEY ,
    name_book VARCHAR(200) NOT NULL,
    quantity_book INT  CHECK (quantity > 0),
    price_book DECIMAL(10,2) DEFAULT 5000
);

ALTER TABLE book 
	ADD COLUMN book_date DATE ;

CREATE TABLE book_borrow (
	book_borrow_id CHAR(5) PRIMARY KEY AUTO_INCREMENT ,
    id_book CHAR (5) NOT NULL,
    date_borrow TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(id_book) REFERENCES book(book_id)
);