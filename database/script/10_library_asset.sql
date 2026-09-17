-- 52 table book_categories
CREATE TABLE book_categories (
    book_category_id SERIAL PRIMARY KEY,
    book_category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

--53 table books
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    isbn VARCHAR(50) UNIQUE,
    book_title VARCHAR(200) NOT NULL,
    author VARCHAR(100),
    publisher VARCHAR(100),
    publication_year INT,
    total_copies INT DEFAULT 1,
    available_copies INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (category_id) REFERENCES book_categories(book_category_id)
);

--54 TABLE Book_copies
CREATE TABLE book_copies (
    copy_id SERIAL PRIMARY KEY,
    book_id INT NOT NULL,
    copy_number VARCHAR(50) UNIQUE NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

--55 Table book_loans
CREATE TABLE book_loans (
    loan_id SERIAL PRIMARY KEY,
    copy_id INT NOT NULL,
    student_id INT NOT NULL,
    loan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP NOT NULL,
    return_date TIMESTAMP,
    is_returned BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (copy_id) REFERENCES book_copies(copy_id),
    FOREIGN KEY (student_id) REFERENCES university_students(student_id)
);

-- 56 table assets
CREATE TABLE assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100) NOT NULL,
    asset_type VARCHAR(50),
    purchase_date DATE,
    purchase_price DECIMAL(10,2),
    condition VARCHAR(50)
);
