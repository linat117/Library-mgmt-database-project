-- Create database and use it
full_name VARCHAR(150) NOT NULL,
email VARCHAR(255) NOT NULL UNIQUE,
phone VARCHAR(30),
membership_date DATE NOT NULL DEFAULT (CURRENT_DATE),
status ENUM('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB;


-- Authors
CREATE TABLE authors (
author_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(150) NOT NULL,
bio TEXT
) ENGINE=InnoDB;


-- Books
CREATE TABLE books (
book_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(255) NOT NULL,
isbn VARCHAR(20) UNIQUE,
published_year YEAR,
genre VARCHAR(60),
total_copies INT NOT NULL DEFAULT 1,
available_copies INT NOT NULL DEFAULT 1,
created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


-- Junction table: book_authors (many-to-many)
CREATE TABLE book_authors (
book_id INT NOT NULL,
author_id INT NOT NULL,
PRIMARY KEY (book_id, author_id),
FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;


-- Borrow records
CREATE TABLE borrow_records (
record_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
book_id INT NOT NULL,
borrow_date DATE NOT NULL,
due_date DATE NOT NULL,
return_date DATE NULL,
status ENUM('borrowed','returned','lost') NOT NULL DEFAULT 'borrowed',
FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE RESTRICT ON UPDATE CASCADE,
FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


-- Helpful indexes for lookup
CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_borrow_user ON borrow_records(user_id);
CREATE INDEX idx_borrow_book ON borrow_records(book_id);


-- Sample data (inserts)
INSERT INTO users (full_name, email, phone, membership_date) VALUES
('Amina Kebede', 'amina@example.com', '+251912345678', '2020-06-01'),
('Samuel Tadesse', 'samuel@example.com', '+251911223344', '2019-09-15'),
('Dawit Bekele', 'dawit@example.com', NULL, '2021-01-10');


INSERT INTO authors (name) VALUES
('George Orwell'),
('Jane Austen'),
('Yuval Noah Harari'),
('Margaret Atwood');


INSERT INTO books (title, isbn, published_year, genre, total_copies, available_copies) VALUES
('1984', '9780451524935', 1949, 'Dystopian', 3, 3),
('Pride and Prejudice', '9780141439518', 1813, 'Classic', 2, 2),
('Sapiens: A Brief History of Humankind', '9780062316097', 2011, 'History', 4, 4),
('The Handmaid''s Tale', '9780385490818', 1985, 'Dystopian', 2, 2);


-- link books and authors
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1), -- 1984 -> George Orwell
(2, 2), -- Pride and Prejudice -> Jane Austen
(3, 3), -- Sapiens -> Yuval Noah Harari
(4, 4); -- The Handmaid's Tale -> Margaret Atwood


-- borrow records (sample)
INSERT INTO borrow_records (user_id, book_id, borrow_date, due_date, return_date, status) VALUES
(1, 1, '2024-09-01', '2024-09-15', '2024-09-10', 'returned'),
(2, 3, '2024-09-05', '2024-09-19', NULL, 'borrowed');