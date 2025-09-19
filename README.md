
# 📚 Library Management Database

This project is a **Library Management System database** built with **MySQL**.
It includes tables for users (members), authors, books, and borrow records.
The goal is to demonstrate a **well-structured relational database** with proper constraints and relationships.


##  How to Run

1. Make sure MySQL is installed on your computer.
2. Download this repository.
3. Run the SQL script:

```bash
mysql -u your_username -p < library.sql
```

Or open **MySQL Workbench**, paste the script, and run it.

##  What’s Inside

* **users** → library members
* **authors** → book authors
* **books** → book details (ISBN, title, copies, etc.)
* **book\_authors** → connects books and authors (many-to-many)
* **borrow\_records** → tracks borrowing and returning of books


##  Example Queries

* List all books with authors
* Find the most borrowed books
* Check currently borrowed books
* Count books by publication year


## Features

* Primary keys, foreign keys, unique constraints
* Relationships: one-to-many, many-to-many
* Sample data included for quick testing



##  Notes

* This project is for learning and demonstration purposes.
* Can be extended with triggers, stored procedures, or a front-end app.

