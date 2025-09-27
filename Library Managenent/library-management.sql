-- File: library_management.sql

-- database
CREATE DATABASE library_management;
USE library_management;

-- Categories table
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- Authors table
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    CONSTRAINT chk_email CHECK (email LIKE '%@%.%')
);

-- Books table
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(13) NOT NULL UNIQUE,
    publication_year INT,
    category_id INT,
    available_copies INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE SET NULL,
    CONSTRAINT chk_isbn CHECK (LENGTH(isbn) = 13),
    CONSTRAINT chk_copies CHECK (available_copies >= 0)
);

-- Book_Authors junction table for Many-to-Many relationship
CREATE TABLE Book_Authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE
);

-- Members table
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    join_date DATE NOT NULL,
    CONSTRAINT chk_member_email CHECK (email LIKE '%@%.%')
);

-- Borrowing table
CREATE TABLE Borrowing (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE,
    due_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    CONSTRAINT chk_dates CHECK (return_date IS NULL OR return_date >= borrow_date)
);

-- data insertion
INSERT INTO Categories (category_name, description) VALUES
('Fiction', 'Fictional books including novels and stories'),
('Non-Fiction', 'Books based on real events and facts');

INSERT INTO Authors (first_name, last_name, email) VALUES
('J.K.', 'Rowling', 'jkrowling@example.com'),
('Yuval', 'Harari', 'yuvalharari@example.com');

INSERT INTO Books (title, isbn, publication_year, category_id, available_copies) VALUES
('Harry Potter', '9780747532699', 1997, 1, 5),
('Sapiens', '9780062316097', 2011, 2, 3);

INSERT INTO Book_Authors (book_id, author_id) VALUES
(1, 1),
(2, 2);

INSERT INTO Members (first_name, last_name, email, join_date) VALUES
('John', 'Doe', 'johndoe@example.com', '2025-01-15'),
('Jane', 'Smith', 'janesmith@example.com', '2025-02-10');

INSERT INTO Borrowing (member_id, book_id, borrow_date, due_date) VALUES
(1, 1, '2025-09-20', '2025-10-04'),
(2, 2, '2025-09-22', '2025-10-06');